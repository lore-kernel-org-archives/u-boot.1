Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26C6606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rVvh8scX;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=mRiU16hF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5CD260FF5;
	Sat, 19 Dec 2026 00:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PKW7C9J3QGYc; Sat, 19 Dec 2026 00:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 001FC60651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797638886;
	b=ZfclqfEUYnN3NdqOXDEkQZAlNGMv2wX4sBiQUN9Ksfw8ont+GmlC8RoIx2w7meM4S+8+
	 WoXpSe3NehHNOmgResZ+b6a5ln2LPkTVGAp6cnKUKStWHwP8q4Y4JazAO93EojpXqhLbE
	 t7qMiClj5ZbhcY99pAVCaRtdvXo5KzDFQGfbf1Ehmf2RfhJEmSm9BlS59eeJLytrWrFWo
	 MaMvKP/OUcxG52OpxEnG1ab574ZR88LURP4Nkc76mSeTxnzL4iKnPgCYqt7Y2H9fpFEGO
	 2epOVZjT8N9HaNM2UhsPa4kkNj2GKcvs46beK/GlEzp1JZUK2SYtJ6nmRT/M8UsL6Ww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797638886;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3i85Cvh9P/ZKrzN1fztXgDHNjq3vwqVjjLlFkMKqUjo=;
	b=CkrJuMd63UB+8v55bNPig5I/KcROD+SV3/yJyeBj/paDIXJx4oGExGa9CF8yLXwwwLHb
	 /cm8Yv145dP9o66BVg+PHPtUQLLpOuvh+Vvq0Q9ILRu0U/KKPdcIYyiNC7Py7LUv5k0e7
	 sHWsB6mmKie4M+0+nrOd1O1KlTea1lrwoxD5u/WM9/qPoXefO3qVPwFh/xSc7ftOYSXOH
	 Hf4zvbtRl8sb3xbU/4+oNqe3NRS9NQW7/w/KByGiUKdBbSEL0OVsO1fJj9JnOAgi0kW0q
	 +QR5Jp70GNvoaLZsb1VmGWdKka6bPWmTsJpeFLttpy9FwbUUV7oX868Bm8W/4DtyJ+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797638886;
	bh=3i85Cvh9P/ZKrzN1fztXgDHNjq3vwqVjjLlFkMKqUjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rVvh8scX+n2iyAcCHdVW3QWfOwBXFiR46K7Ahn/5Lhx/b9Oedqq0P4CXuYZH90aNx
	 LT/mrzl55Tgg3qDvir39JKItgw77k9Sp9j4lHudExEIcb9AyJXcmoL8Mb+8U6tY/vp
	 UYEwAuDOT7liu+mHgVRSiQUcJTdJkD3iSusjEHnMi6kWsVDPeDw19wQ4kKZhz5+JRW
	 NSS/6uUBHHRKU3O6rIuUtXWetuL60itD3ZSAHjkbSpVxTNGdoKMUTmF69BZIeQSzlV
	 GM3WXTBrrc8qbWroyI+BuuQpf+bkjXnoS4tJZe1S3QmTtFu29HycyOKENDbHoVwfmO
	 3Woa/QKfBY/fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 001FC60651;
	Sat, 19 Dec 2026 00:08:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B5DCF3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:08:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3904282628
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:08:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gERAsQFSK3T2 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:08:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8FBAA825B1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=mRiU16hF
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8FBAA825B1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:08:03 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-5848dfa446cso422952b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797638883; x=1798243683;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3i85Cvh9P/ZKrzN1fztXgDHNjq3vwqVjjLlFkMKqUjo=;
 b=mRiU16hFm5bqW6dQfkx+cdeGc/wQkMf7UDdHJqQm4AAge5Se9aIGk4VucZM5f2lfJf
 c8oo3R93ewH7Hf8wMLulIfFT2QElH6zxeyT9v8gcKkzWwKE97KvO65HbykHWsT+EIAZh
 180qaRjHjCCP9G10ctiSypaAhVNsE/4PCZiGs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638883; x=1798243683;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3i85Cvh9P/ZKrzN1fztXgDHNjq3vwqVjjLlFkMKqUjo=;
 b=bAIuCAqMg8TTMvYeg6+o8i4zujewa1mP5+2wz9RTXFTIOb1kQ/lSPjv7qC+VDPpwcx
 QaWxyB/ClAtz3xyKhml6N2McVCFZeVqX/55/rN18/Xqr70zT5zN9LSQaTCQKwLgWCntG
 8XBs1AUTMSoa8HffeEpF1pTkjfcDoFHnkj8t0vbejO2mphNHKQMsuZp51yRMDrIsYRAk
 LwWYGI7quySMo9rNSLgCY1+1KOiAv+ENigbVZdmLOSsAkSYjuFTkXvm3YkAv1fnETzxs
 ZFgBewVKGDzAQzuTvO6NrKKnitWA950/m/Gmxn8tmgMFmPkVnFVw8p1wzxiioBM+xcJE
 92Fw==
X-Gm-Message-State: AB4q+uEdl1iTfmQbNbOgitEpNXsAusces59LWTfUn4rEAkGNpi4zr2Dz
 MlcjoEtLSnTFtZ2YjXz4BxhtAbDONCk+JTBiJBpoPw/iNu1hemTjo72EIDimOYVnGOYDil/T28y
 boIY4r/kYmC3D
X-Gm-Gg: AZFdTZcG6k9pR1B6CfYMNciNDoyQzItgHEp3lf8SqCvzEG6lWsc8r7vrUu1pojj29jC
 GC4qexo74jydI+U+S44uEov0erQ7z/IPq+zbkfuU6S0X5yi5xAFB5ovcVVKzVr9K8GhwnN9XaZb
 Hkx3oZDJWVzWLiCDN1u4rOb9BkpoGrVM5d7v1XJ+rRIfuVvMgUziTQOFmhhAamr6SM1JmUGN2O/
 LUXkN0JVe+jGE2Xz5LrrU6hI4jE59Czdsqu2yoURXbBzT2KWQDBsz0A4+Brqam2Ajq9vo7rX9EJ
 LR0WufXsGbxjopjOO5Zw7bOZWdPIYdoKNwsw7tEIw30voxtzyNQkN7EJBtopnOzqwY0ZtovIFPl
 0tYFNnYpWnww+Ex5/V3H78he3lgE0F//sHTTUV9xdlGCN+uw6ggg2zTJnt8k0OULwGf2C9LURT9
 SSU6KP/n58Un8KIjHFQZsn4vjcIHRB+yQfzYSlqGpKW4OrXtTkdgu6xzFZ1ClfZmwAAy702GVe2
 yAepASRz3uRp79jF4CcEs/57V89T+fa36Ui6T5hJ8s8aq1o4tvlS/SivZnsa7dEwXKxvnomZGmb
 YwsAlY9leaSZWwjeY0AVvBfBuxCovxemNrMvN4aG+j3/5CyeBYDw/9TzzmKRfweO810A3U4ieX3
 loz35NIvLx3Oiy64hrbjr5z7y7dW48BEPOEdSXJfmmR/6HWxHFcxawSUNhcLMKzc7Q8igYMc/4r
 JrBFA53D04or6DsyMoP0lOLKrxHSaxTiZTXDi3ZniiplutmUTNe2Gd
X-Received: by 2002:a05:6808:6616:b0:581:b833:6c82 with SMTP id
 5614622812f47-58543a9905fmr245172b6e.67.1797638883020; 
 Fri, 18 Dec 2026 16:08:03 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58562d3f3ecsm34358b6e.2.2026.12.18.16.08.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 16:08:02 -0800 (PST)
Date: Fri, 18 Dec 2026 18:08:00 -0600
From: Tom Rini <trini@konsulko.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] serial: ns16550: Support the DesignWare fractional baud
 divisor
Message-ID: <20261219000800.GA1927891@bill-the-cat>
References: <20261209081023.3177481-1-joshua.yeong@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="zhM085fp4A1r4OEd"
Content-Disposition: inline
In-Reply-To: <20261209081023.3177481-1-joshua.yeong@starfivetech.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--zhM085fp4A1r4OEd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 04:10:23PM +0800, Joshua Yeong wrote:

> The DesignWare APB UART can add a fractional part to the baud divisor
> through its Divisor Latch Fraction (DLF) register. Without it, a clock
> that is not a multiple of 16 x baudrate gives a baud error: at 25 MHz,
> 115200 baud needs a divisor of 13.56, and the nearest integer divisor
> is 3.1% off.
>=20
> Detect DLF at probe the way Linux's 8250_dwlib does, by writing
> all-ones and reading back the implemented width, and use it to program
> the fractional part. UARTs without DLF read back 0 and keep the integer
> divisor.
>=20
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>  drivers/serial/ns16550.c | 87 +++++++++++++++++++++++++++++++++++++++-
>  include/ns16550.h        |  4 ++
>  2 files changed, 89 insertions(+), 2 deletions(-)

This still needs to be re-thought as it leads to non-trivial size growth
in SPL for a lot of platforms and at least one no longer links, as well
due to size growth.

--=20
Tom

--zhM085fp4A1r4OEd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayXK4AAKCRAr4qD1Cr/k
CkeLAP9RjDvXE6F5ERaUe0gzt5NSgmpsAz/DOjLYbQrEIi0LaQEA/DZLulkM1HDt
rVqqz8xhT132uB5Ugfymls3Rs5ke0wk=
=ByU7
-----END PGP SIGNATURE-----

--zhM085fp4A1r4OEd--
