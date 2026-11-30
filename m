Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485D5606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 23:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qfx4XHQJ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=uPKOSdEd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 920A580F5C;
	Mon, 30 Nov 2026 23:31:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BstXbcqFu461; Mon, 30 Nov 2026 23:31:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC44980EF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796081495;
	b=NmJDybSxBR1qzsf5nyWYd3i+EdcXlVr8dekQRpnIf90ycTdbJel2IxUToy5+nwBcZBGS
	 UXef7Zbx5HXWG+OQt7I7VWLvDMKTIpgyGo36tL19xTV9+AyKlD7gzZ2jCUlU2jWZvsDSa
	 VOj1oOjMENV+BA0N9D5SVl/je4jZlMWbxJTGHdlqyM7iTmY0kprcxTbaI1UNpiZ8pS3hq
	 ULRPHlIuC6bXEin+4rPBw2OXq/UcWJk6yVQPcae+sNJYj3/7/HeRF/gcCh5FgyOSaRNPV
	 0VgHMarpK+ZTfoyRRF1BqL4/yZhGZJoB3gN5gEAwSdgL+EhEgvUxQFZyQSQv25pDZig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796081495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sp1F7rpphdtN+k29H2z0UkbZ5hHjibdzivlbbfU2nOI=;
	b=nk2TAt11JWDiQvyZr8MtnMdbegMvjfhISwTCVZMRNtrjvo8CLOsQVYRhl8+w3WLCIk18
	 RFv8aJlbB7cPWdv2NGSiiI9gHgOTgUsOpKOvvYCWaBPOqdB6cYXwpP5bZAMtWk0QJsXfO
	 iz09qKLW0K2qNnzUrXRyDC7WiYyEBv8jWdCFSDndVEGWeTnqNzuVcI8NMWWIUCWe6X/wz
	 T6xHQkCleXB65u7IgKGKa64oxHcHWyuNqcfGpOwilqAv3//4gD61JWvZ1rTkc/83FXL2k
	 NgPe8i/hQ2SUQ2HHGKszbnvyyxicaL6SQArd8nsshv/bfsybknM0ZFQux3PGYGHX0zg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796081495;
	bh=sp1F7rpphdtN+k29H2z0UkbZ5hHjibdzivlbbfU2nOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qfx4XHQJ2SN0Vn9xpPNmYNkvMt0xhhCF7uaI1XkCBLmPyIhowEysOOkWKw4bS1iu3
	 ULU6mMK9hu28PFd/zHBgBWG0vct1jKcJPQCH9z+PObemMx2DvuqWam8YAaVbL/sXi9
	 tZuOb2G/5EzvyS0sTXvKR0BibROY0Fy8a3kHRZju3+0BhBHUSJVOVALsVK+uxHE9Yt
	 nWRz6l8ZUT9U5F2+DLaPGS6/oQhcdr0lxz8cnfthvQK02evw8JfZEbq8cXHPD9jDOR
	 AWf9sVeOogHOBTVoyAsHy5N4I7JTcD7+uCKtAWCut4R1sVL1m6jJ1A6qVh7uuthxD1
	 eyFmqJt80BTAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC44980EF9;
	Mon, 30 Nov 2026 23:31:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 39447523
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:31:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1F75C607C6
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:31:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IytKgZXNbzLv for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 23:31:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 30D28607B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=uPKOSdEd
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 30D28607B9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 23:31:32 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-4adea5b7a2fso4129070fac.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796081492; x=1796686292;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sp1F7rpphdtN+k29H2z0UkbZ5hHjibdzivlbbfU2nOI=;
 b=uPKOSdEdy5qJX6goNOilUk8C3iZWzKogNxiOu9G0Bir+846qeAAQ7DTyXR4E1cf5k8
 S9zMDfYrFr29Cjf2QDfHwJ5XLNboyUotnAF+I9XVlRJsfonpuOBYlZmTeSRh49UfuxdZ
 tiNZmd3J5YDkKZFEIV1rFtidFTMd133ObatzQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796081492; x=1796686292;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sp1F7rpphdtN+k29H2z0UkbZ5hHjibdzivlbbfU2nOI=;
 b=gXmxqaybSqRJZGUlh1XBC9LB4wHxptAFd03P5OjWmLQjx+aiN1mzgOs2idKhtKFOBd
 9qqjRh1MsDdchXEDm4m+tbjkpGC8yF9Dv+/1fcqZt65D1yRA8RZL5d/hkCMUGc4oh/8r
 oKvig2lONI5AfnXE2OE3VWQiaCn31uhXlRrTzYBi5WGziQYkYnhY8TTdcJZCNdC9WnxP
 i5YRe2hpml6gk/QZkxV3q/xfP2SsfDbz1gPTCFv3JrH96J53TRid6edfZyYXRH0XHU0Z
 Ix5aS/o1zXduCsAy5Vtw7aA8qvn5wiJMkmkUJx+QCBaqGRLGAa5LAR4fsKZ/INEo+1tF
 rPJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEv8psZHew0CfAeIR92cAowQJq89+M4wvtybbqtuyvkfnyoxPIsLU9Dp08AAeN9FCD6nwpxHB8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9UP7AG+OTMHhRpEBKOfL82VXYgEdd7geWh6NUtSfXvYFQXnpJ9
 ghmqomI0xwP5A7Oo5zcJpT/jwuiBTAuts/yWT+BNDrAPmAPqVUcN+xPVK/vDb3TvPuCy947kfJB
 JzJxxcdoRlfGi
X-Gm-Gg: AZFdTZdXHgJqe9v4hH9PZWVh5uuW6r2a4/O/6cGhtSLLeKiqYw+BvCiNrUp53AMY2r/
 V3UT4HhXIB3U6vNeTvcfhdIqyM0a0r4B+hksNYcpQs/rjYrnUeIv78dmxfRQR+t01yprk9iUFIl
 sNeDl3KZDrIBLTMWekl21mY2YoyKItMwAfqZaDzbGJdusPMvZc6AF7YOIUosjay5WSOQ29D2u+q
 RYYq4o9Qyv0siC63RLZ0OQcbPgIu+2LYIUqtaAzYfhl2r1skoBq+tEImfh+KePKRCV53HSDe8Kd
 4gnB3UgTaCJUh+E2N1QHrXSHOF3gX3s/u1VKGtjbfj5y1Yc2sdcj1YMJfnAXv7YZbNpo2VDt4yX
 r3degVUeCgUl5f2oj/wC58A+NFUHc6R7MD7/qtY2t3NxLtpKtYt+0H0TnQzCWXBAcvLMqOSTW7c
 EDrU4E/JPrjkJNpO5qU/GW5lvYwIK29fLp9C123Iqr592KFpG3kYgM+KibSoW2U9WQ05go6e6JG
 LHjU7eWWmXVig1llRIdU0pbQO6WCAklHXayMbrsSIVT5/EBH8gSSqEUlO9pkKTYxSA369JCyqDD
 DL/kQ/T2zcH71lID/RQHTue1++4nvTvarso30M1cX4i8mVUbxT+/5Hi1gcc2815M613rIsD2Tzm
 /zvnmDQ1RIqgfdr5yQwSgvaOIaO/7ILeKF135WO6PQvqXzt72XvJcBbKWwwEU9lw+BhlfY2KLlQ
 mwbZzYoXCcAIKUz3x7O0Vet1whQHYZf/o=
X-Received: by 2002:a05:6870:e134:b0:494:7435:ebc9 with SMTP id
 586e51a60fabf-4bc870cede3mr33734080fac.52.1796081491720; 
 Mon, 30 Nov 2026 15:31:31 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5b07d57csm29607074fac.1.2026.11.30.15.31.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 15:31:31 -0800 (PST)
Date: Mon, 30 Nov 2026 17:31:29 -0600
From: Tom Rini <trini@konsulko.com>
To: David Lechner <dlechner@baylibre.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] MAINTAINERS: Add David as a binman maintainer
Message-ID: <20261130233129.GU3176972@bill-the-cat>
References: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="/J5htpDxDselpDNR"
Content-Disposition: inline
In-Reply-To: <20261130-binman-maintainer-v1-1-dfc7df20971c@baylibre.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--/J5htpDxDselpDNR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 05:23:24PM -0600, David Lechner wrote:

> Add myself as a binman maintainer to help Alper with reviewing and
> picking up binman patches.
>=20
> Also add a T: entry for a new binman custodian tree.
>=20
> Signed-off-by: David Lechner <dlechner@baylibre.com>

Acked-by: Tom Rini <trini@konsulko.com>

Alper, I've invited you to the gitlab instance at
https://git.u-boot-project.org and I've created the tree David mentions
here.

--=20
Tom

--/J5htpDxDselpDNR
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaw4HTQAKCRAr4qD1Cr/k
CvhrAQCwiRJcHeC/xBLa2EyBL4PH9YL3sB4DMz1uz+bP+NnA3wD/XZAcvSNHmu9e
ACczuSy8W0NyDR9M/uo0E8cVxFMXdgI=
=rXub
-----END PGP SIGNATURE-----

--/J5htpDxDselpDNR--
