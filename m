Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7882E606A324
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 18:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt8wZ5uU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp7m14xcKz30C9;
	Tue, 15 Dec 2026 05:21:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797272465;
	cv=none; b=HT3K0NLHmoLqkBukGa0WVvER0W3ZO6ysSuZQXgeOxWmPRVAo7PPRxn39fBddEKVCNOGb+kP9CknnjZWUCxNvx3L9yt/Zv0U/aTGHFZeH3oKYxY1gkvgadzsdXpD+7IbQQPRh5TSifEll/ycr3x0bQ6Dmt0Wu0n8jrVYKfZrDuY4oD+tQZ/5We+2IQdICBlhHFQIDbArcXah2HZ91u8Tfvyk886V8OUKQFqU7FYGp9E+RYddh+0Iadw1lZOQ1FR4pjWE90+oiXJfrD/Z1vlKmWP1Kg5wzqt6x6ES08cwwpa7Qtvx6AVT6M/01ON0HTPw81UgjpCy1RWkUKKx3SJ+nwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797272465; c=relaxed/relaxed;
	bh=BBb30As+/eoV7B2dp9eIXC4ZEOJ9TEcoZWtDVLiB6FM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WRHPymBP5rGFEo2IiOL2RbA8BNk3vBTKC1d20KkoZeqpMC2uRdviQUas9VD7wPReUkFPdstC86HZTMaVypvNI49CNCkhaEcms5ZyiqpOsVkub8ogE9ghID6aTJB8JWR8cGQRcTxp6jITLJhLZ82RUraNHQpY16bR+rmdLq3yMW7km+jkpg36DKkxEOZaDcWAYq5c0E+RVQVv1BjXE5/E1mNbXQQIFfCgXLECCF6Qp6Uk3inoGb9t/x3PRiBhM+5zK5dKEQG6IvzKUrYAjF621/NA0RASMJjoMzOEKRwn7DBFG0/WFJqMGqLfWV6vo8W8RQAKQqD7lkqObdnzZHGUeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt8wZ5uU; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt8wZ5uU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp7m04qyTz2yjn
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 05:21:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BE8441750;
	Mon, 14 Dec 2026 18:21:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46EE1F00936;
	Mon, 14 Dec 2026 18:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272462;
	bh=BBb30As+/eoV7B2dp9eIXC4ZEOJ9TEcoZWtDVLiB6FM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qt8wZ5uU4Z8scdyhi9EedYo8JI0qxUXsoO0BxyF85ksNHpz9HjgXYntDD+CF6Jmga
	 cx+48auLtfNSl5B7etCI+q22H0mCwIden0WUkaKlJBnuMYfGLKk/ZmFRjydBPHbsN4
	 haPmILCPhDdQPFpkVhygTB8ETP2JnGHE0qR5J8Xxqc4HTbLScy2dIFcmX5lsWkOIYP
	 gCrePJfP/gAdobe4FqFbquXJS7CDfUDeNfhWbacGrLuFvNDWhtgbo3MKZxLrQ2juA/
	 Qq5J3HKNnStc3ETGzEwg4zlRXBlNSLLQnXdPBH3TAh9dEUFadKl7syBsF05F5dl11C
	 GN2foJXyQJVxg==
Date: Mon, 14 Dec 2026 18:20:57 +0000
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Gao Xiang <xiang.gao@docker.com>, Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the vfs-brauner tree with the erofs
 tree
Message-ID: <a9dc978c-7a45-463e-91da-02ec42ad7b62@sirena.org.uk>
References: <ax_xuQWM6Wetgrqw@sirena.org.uk>
 <20261214180127.1845910-1-sashal@kernel.org>
X-Mailing-List: linux-erofs@lists.ozlabs.org
List-Id: <linux-erofs.lists.ozlabs.org>
List-Help: <mailto:linux-erofs+help@lists.ozlabs.org>
List-Owner: <mailto:linux-erofs+owner@lists.ozlabs.org>
List-Post: <mailto:linux-erofs@lists.ozlabs.org>
List-Subscribe: <mailto:linux-erofs+subscribe@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Xh+ZKFZU3LVLA4lE"
Content-Disposition: inline
In-Reply-To: <20261214180127.1845910-1-sashal@kernel.org>
X-Cookie: You buttered your bread, now lie in it.
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Xh+ZKFZU3LVLA4lE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 01:01:27PM -0500, Sasha Levin wrote:
> On Mon, Dec 14, 2026 at 01:41:20PM +0000, Mark Brown wrote:
> > - 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
> > + 		} else if (file_check_backing(file, FMODE_READ, 0)) {
> > + 			fput(file);
> >   			return -EINVAL;
>=20
> The fput() should not be there. 69c0ecb8d3d9 ("erofs: open extra devices =
when
> parsing mount options") dropped it from this branch: the file now stays i=
n the
> erofs_device_info and erofs_release_device_info() puts it. 8a424a87b31f
> ("erofs: refuse files on pseudo filesystems as backing files") only chang=
es the
> condition there, the fput() is context in that patch.

Huh, I could've sworn I remember deleting that.

--Xh+ZKFZU3LVLA4lE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgM4kACgkQJNaLcl1U
h9AuVAf9HxiwDl1AjiYXFE0gYLIl+4h1UXPtSUcLcBHXFqPrdJhdjZPqyND7tpp8
WJX4UMr0KmoIITMFv5sZBrxHEINP/vO+jZGuBW8pxil24Io1VgvcoPnNbLWfwBu1
H8143I52gAsA8PiKFvA5RD/xKllpkS/UwzJgpzWR5+1Or4o1qLpvAo2n7cyzZ1Nm
ZOOWCQ7dqXWH6Edq2h3l2MqCX555BidCTXJsqq3j+SYVgET4BnPttil17d4M6Sfk
pbFAqypMMNmO6YiEBnzXtPnfriVI7VOBXY2Mn9TpfSqhWYPd73vjV5CuLOpY1XZx
rWr1IeC8Ga2nsFvJ5SiRjtnY32N+ng==
=dZ6Z
-----END PGP SIGNATURE-----

--Xh+ZKFZU3LVLA4lE--

