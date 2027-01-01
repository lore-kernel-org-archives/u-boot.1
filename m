Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405FA606A699
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 18:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hAMdG4i0;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=qZokInXD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16F6380C68;
	Fri,  1 Jan 2027 18:13:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xNhoJ8c5EXtR; Fri,  1 Jan 2027 18:13:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 721D880C6E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827232;
	b=DC+uLaoIUOhmCGdmhzoeUeupGcd9Qe7u+0GPmoGRsjbwQL/r7QilN3yMpy3ytQuo+A4+
	 WtwUir29F20bOl7tHPygYtBxLvcHJ3SI8D4oDrxvqJoM6lo3rRS92a4viAQ+3ruSCd9kr
	 qkFSud8AhiEHHKEo4tLtKqgE4M5ncpTWRgoQ4vg36gBsoF1J/3VGopn/D3ZQ7oSgV4VrB
	 9ekZp9f3nNZevRv/sIIG4GrhVge7g/Oj27uV58koxZCbbX0DBuzXG4mdKoes1/T8KmgHW
	 YPlW3mbNc9rrjgmmorOLB1UAbKn0PYTUzMVqjLoV3XlosLdiripGOkK3nmqJTY3Tpig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jvGSOpbmqQc7LHhIe+a4KTFyQm431yA2O+OZfiTfnAQ=;
	b=n9ZvvV3XEDQXuallVmj2z784Fwcd1/qPfeUp7dWl7MhB3nHKDLDnvJ4yHNLkH8u6fajh
	 /Urs/8a9f4IY1QeQOa1kMaZt+c7IPB9aiNk15//KWOxosaYv/IhaJIjymh3LTpYJ46gKm
	 qi/xvXIrl5ApSsTbKrPOg/VY1G3WMxVozn6ZbDyhJmO6nAFCqKgpJHsccBvLNjXBUstB+
	 HnqO/tUbUqaQM5YmEKMmeT7b509/Mn07Cn3xVQQ1xhL5aO4cbb/DofTg2FPHdB4KpcAKH
	 ybjR8PpeOq89OjmDTddmuNXv27BtanP5dqOCAGzt9egMjD1Aihy/DIDPnJ5h7Yi7WPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798827232;
	bh=jvGSOpbmqQc7LHhIe+a4KTFyQm431yA2O+OZfiTfnAQ=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hAMdG4i06pG6FcVHiuuFFSJdUfhxiFTlUpiJnGQ6xH5+hwNEjUPZYwjzRlOUIdJBU
	 bHJ0kEBW/UZA1zsSofyeia0M1LP0TzdxI1G+3V++7Hg2emjTGyAu4/ym/Ob/5VB6le
	 MUWQl77L2h5grG3olRv4bkycyJ1GnLeFOB7k1sgyq/fFtMVvhYaYL/I6ruKExqHxLr
	 Dgjxs/JP8j6I4waCq4FspRSFLs2SJtpJZZNmYRB6H15oskDTvvdVZw9BWFLMX/SRzX
	 sPJfO5cjqdMthCHjnvREFROki8WJCU7rdYMdKUaodAIIv9tgd/21KSkugtWvE1eqTH
	 YpuISqBCCWUzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 721D880C6E;
	Fri,  1 Jan 2027 18:13:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24FFE106
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1708660606
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id INrn2SsbEPWW for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 18:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5DC19605E7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=qZokInXD
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5DC19605E7
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:49 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-868a6e0430aso180629a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 01 Jan 2027 10:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798827229; x=1799432029;
 darn=lists.u-boot-project.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jvGSOpbmqQc7LHhIe+a4KTFyQm431yA2O+OZfiTfnAQ=;
 b=qZokInXDUq/B0zOQl+Jbl/sdg0Fqm6mqbcFsZfM6ufNEezJhDKsxd/WlQCHlYq9LwY
 5SsIJXF0Vg/1r6tJCqsjnlc4zI2ugLmFtVD5Jr6HA40japaybmBhUcjvS9LMw/lm//sK
 EdHd+kvO/F/6wpC/rYsJ+KhliOEgaSHos55FU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798827229; x=1799432029;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jvGSOpbmqQc7LHhIe+a4KTFyQm431yA2O+OZfiTfnAQ=;
 b=hx8NeCVc2qYnjsR4fHWSdUgvVVx0SG8PJwtSku//yQCMWJ5qIGDTIT8wzGtY0IvXZT
 wMsWd9lpXyE6in9O7DZw5J1mmv+LpUV77wA10UBgn708ynCxf3cnGEsCsosjMBch062l
 jXicJGWnSt7ysATanMNVT6NqSKt7UFv6sq1QQ7lD8j+CPA4XZofhB3yQZDMg4sKykIdH
 yo1eDyWvh/ZgMGJWxoHTdezTWHmymQNQwC4qnCLYepl8n8/PdzLHYjBEGOvob1ZLJWFB
 9kMUFAWjiIAjSdhvTVTJjrwp3pVPXr77ITLPCN/KKvSALSTOF/pOrzeIiUlXXMLFt4Hw
 12Lw==
X-Gm-Message-State: AB4q+uFn7/WUVwa7tGey4zVC5zV1/KwdOdoCoQjtY0FWV+cmBqCChHo5
 JcquUYfwZb7m1M4rmRKXpXjcvNf4QuZcl05pdCahEPB7gJsTAGWmDcp02N0qNdniqBK8Ecq5PwU
 xyJSL4URRkg==
X-Gm-Gg: AZFdTZeQmowlDQ/WJ46TbaeSah9cLs2y1GoVZnXa/GBDGJrxW3YrwJFUbUoSnv/0Q4+
 WeZiLW601Xb70+1DuO1gLVGdYDQqFDGrj6SaFUeKL1OSvmlVyzq3Va8J0On+cPh3fq7/iVdXdjQ
 UWYbgFvayGcI1FiVLRF22Ihqki8+0a059ZfTKlcn78L/VBAvmZ3LCtWFnTyR8SlVP1zBsYp/aNK
 kSKsxqX+3zA1TzBdiIjNK9BK4+2POYIqsZ3ZsVxzpigHGg2YRRQXEFMXOuvXl/KJc529QRrpD4c
 AGX/T8GrZQTtGRD7c7GeyyjRpnJE+Wl9oXZocNOdnTg90C1yr5rz0r/T11p4satfI2RTwI74aKd
 GJhIe6s/MrrE1H+WpgpRzyGmw2kf+6FzhZC0nlpXd9WRUTO9GUTkcb1FPnsAFgGqSOxVBDjkp5s
 C0nIPUB6MGeXndTE4a06JlvEYjTbPb4KbVEQKOyxtLkeXG5iSn3UaDfoQo9ON+WLcaQA2/G2Cr+
 Mi1K8zMU77ft19UHSlPvXuUBddQCcJX45S6KiaYDMZEyPJMLI/G3APFaKCQdFf/LB7/HDfT5Jw1
 orcvtxkv53S8AVzfHrb2r4wiOjeeH9IOKdRvRz4XZFOVkbbg1e0ePpIVsQ/Mj5oi9kmfJfCmo32
 fPdTbMC1eyI1ZghKCNtKftYpoU3pEdowxJgL7vaCDaGBfF7zxAXzx41128qjrJcdHKjI9amzUqi
 KlXVFI2SRiFuaLZ2iUP5vQDHQ7QCsrjBdn1SUP9da7WCRBRLjPJ/o=
X-Received: by 2002:a05:6830:c:b0:866:8449:8175 with SMTP id
 46e09a7af769-8668449847amr22360345a34.27.1798827228965; 
 Fri, 01 Jan 2027 10:13:48 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665d8b26ccsm35203191a34.7.2027.01.01.10.13.48
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:13:48 -0800 (PST)
Date: Fri, 1 Jan 2027 12:13:46 -0600
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [ANN] Next branch updated to v7.4-dts tag
Message-ID: <20270101181346.GY7757@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ePKt6js/59TX7piM"
Content-Disposition: inline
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ePKt6js/59TX7piM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hey all,

I've updated the next branch to the v7.4-dts tag. A few stm32 dts files
were conflicting and so as usual when a conflict arises, I copied in the
file verbatim from the upstream kernel tag. There were two build
problems I also had to fix:

- Fix arch/arm/dts/imx8mp-data-modul-edm-sbc-u-boot.dtsi for buck4 /
  buck5 now being buck4_reg / buck5_reg
- Fix arch/arm/dts/imx93-kontron-bl-osm-s-u-boot.dtsi for
  reg_vdd_carrier / pinctrl_reg_vdd_carrier being removed from the
  upstream dts.

--=20
Tom

--ePKt6js/59TX7piM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazfs1gAKCRAr4qD1Cr/k
CvBUAPoDHUwTQlWmrobQnMup7CZQi4ZCewLBzrlXb/ufLKNKEAD/eBBTNvBYg+X4
Q7CJ9zZf7z12/xocoj9t5wk8vYklOA4=
=WEHe
-----END PGP SIGNATURE-----

--ePKt6js/59TX7piM--
