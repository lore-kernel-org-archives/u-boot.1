Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1380F606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 12:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Kq07lTzO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kk1iiVAj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC3BD4060E;
	Mon, 30 Nov 2026 12:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rb0FkJ1u9y6D; Mon, 30 Nov 2026 12:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1E92F40653
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040158;
	b=pB5oZqxZn5JQrWg2f9koJpyAmVgw1xaAKfWLbutdc4/2DTYtmmei4kkuA1rTidaU8KDy
	 xw0ZeVJyIjyxm//DuGqh/s+XC+MOUaQTZXSEKOkS5BfMGTtNMb6xIqvZati/ojpnvKsH+
	 NMeLGnjVU9x+L5iqh+YGqDmihl+Mu2rsd3adbys+1HM17WFD7OiZcJmOBgEoYPpyaiTw9
	 KSJ6O+Yop9+e5IVIW1Yy6KplUIqjgPI4TApeOUFXvcqVuS6oOxyvzYBuH1cc3yO/H2CjR
	 z91RT1oXFH+cq8SAyQFkOKM2DxbGjx21067A2L60oAUgnfTZJJMIGBFWJAVaGwo/C9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Y/+m1yhRuZO8/Yg71aF0iPeHJLTQszILTRczbm03/HI=;
	b=pVNsaf7ujISZqujbUGwhooKnT1iuVb3MSiNHDZ2o+0XDcclIDQY3TpcvVIA/O9ShM+Qi
	 Do4nI4RphE+yHkxfc1paUTOblyHmGFRc6Caznd6nfeQD29cSyhXsLoDg2VZDq3+NBxJ2o
	 4vlgZgucCt6xmJ5uG9ZRqYh5IU5fMQ3hU2buBM1xw+DdP7fcudeF0zODh3pALfqRhL/Ig
	 W8Stl44/bwUFrwxwzQjqq+DcZCYoKzyUrywQkrhCzoflGhpXT2WGKsjvkXaUEco3bGQiG
	 FTbQruHqORKA4cOS2qfte7v/yERvxSCUkb0oDw9BMAtSL3t9N4lXG1/Ctr8hfA/Lmdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796040158;
	bh=Y/+m1yhRuZO8/Yg71aF0iPeHJLTQszILTRczbm03/HI=;
	h=From:Date:Subject:To:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kq07lTzOH/j5+KLWhrsLGYn7CKEhIxiarj5pjfP/DxIq7KgT5CnHPBBF8dBglWdqq
	 c7cXt42fBK2uryB3L/2u26HimoUdaLcvb0V/ur2F5uo3hIUtlLmz80YkGbGaW2kEDD
	 jG2pZxjjOr6PiYYzFWxXAvksrDY4Obe9iGrEQVpLS3w43b26NSLS/MKGSFLBFamsgX
	 ZSRT3jpH0UGCTJV9FyqFFFj6crRqxSwzqTsZH1zcpzfkRUCpr99QD83iW08c1Cta+z
	 qpukdoHs3E8pBmL6mTB2PL5aQQNP3p4J7912P0PJdbQYBv/XOzmXY/b7mdXtXZNPb9
	 ojfGw0TR3jpsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E92F40653;
	Mon, 30 Nov 2026 12:02:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DB7226D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:02:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E7BA580D4F
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0MoQConQiEqe for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 12:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D42F68087C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=kk1iiVAj
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D42F68087C
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 12:02:35 +0000 (UTC)
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-9211bbce3abso79831766d6.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 04:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796040154; x=1796644954;
 darn=lists.u-boot-project.org; 
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Y/+m1yhRuZO8/Yg71aF0iPeHJLTQszILTRczbm03/HI=;
 b=kk1iiVAj9FjcUgUOixihV36hlSEwt8J8hp7LdpvRa2D23SQ8yutT+Mp55tYeirq1jt
 V+KCqc4yv5eQ0QR4LMz12/rzDz1RSjqQEAVilAkyzIJe4qi1sntscx2NcyZ4AYptEXdW
 4BdQEII5RqrL+v8lPO47gHE0K2Gt7ZyRbq/73UerdJpbJxPSi2FNs6bCTkDaaKKsqFbS
 Aq6YN7itVZwz2i2VlCsnLK6+KbXFvrApBKtM2RTxiFa1TLMrZjYZy8LENYp9nSQt5VBO
 ZSC3uA/WiMU/8zWS1rDBmhq8e70yj6ibqH1+X+wIyV7gPhhAZMuIAB3Y93GvTbO8tBTL
 UjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040154; x=1796644954;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y/+m1yhRuZO8/Yg71aF0iPeHJLTQszILTRczbm03/HI=;
 b=tN50SBMKHFN7kC4BaaCdmk2fEzgY5/MxCm0545QAX/5nr2CKsj7XPxjOkqettyZNoO
 taofjGeKf6MD9/82keJfn2WNQwCLDHtmbK/88Wh9eegKOeOIJZggRDOeuI4w1zS9lRTp
 KT2r5E/EEi232PFoeN16K9+VB/AYShwoRwZNulMGykjMqdBmp9UMId/mv+KpoPKvjVnu
 NhHha7ImvH26VgSryHYAh+3YD9l7BFIvpc42BJKdb2FaOLdf4wvCYB1oKiiCGVynnqe8
 QxqHAHEtgXM9EtFwNWkMsdw6mHofuSDP/JnwK37ATWlHn5x/J+vQL//fumhdYfkuwvLm
 fAeg==
X-Forwarded-Encrypted: i=1;
 AL+hErE2opUCZ30sSLP+zEAgFnu8b2jqarTXowbiZ7C8h265HoJOiDjIJ29/DVu004hwCudpy6GoCzk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+hrS+7cYObLOD6YU/tZ8Bbv6NTKnK5XRt6C+aI/636XlFdk76a
 jGwjR0ze/+CdsANfnqhJRFaYL4d6RH3SpaorhFmmC3pI1Y2EkQr6P9yRwqPCTHsLPPJRJNvDUu/
 9PJEjqRrpx/bt4ksE1qldt4DgGdvj7dfhKx1N
X-Gm-Gg: AZFdTZdS7+Oe1wk/1mkuL3dtXpKHBCZ7f2nPDXYzCFSJPiVSPZG8Tq331n8nU/TkpoU
 DVGadN1NRb1um0pKwAkLyGbQS08tFEym84bk6bMOrTSGM1EQm9q91lfCZG3ePUc+tHproF24puU
 lq491u96DMNX7ynqS8DfdEMSGAJBHU+L3WMv9HlQuDmKaPtQprzZVtIEsCrdDlQ2qU+1rOif5/s
 HkyQCmnpNnSe5xjxCYYr+rBg3Fij3jUCdobQs41dFTZOZoaPo3RoRrg5usXyFO5fDfwjpV8o1G3
 Pn1OaR0C4RIYRhELc/OWdmebz1WlYXmBa7vRoQX6ge4rEGl8PuaDXRWJ59LZIBWmMUfBmNmoKwl
 N0iRJTYQSTaoILidfpJ6DBCYhucr+eI49dg8ZCw/L5QNWNNqk+JYyxRL2upSqcovX/dBhKZHB/a
 BHJNatsDYnRjhFJbVfY5yKv2cI568H3xMZ/E3XL4riQw0tePGQYnSxpdZJn9IjsBia5i4anCLxC
 nfFcSRP5CGOunSCnRqYnzq9dn4w1WIyAB0=
X-Received: by 2002:a05:6214:3206:b0:921:7ad5:199 with SMTP id
 6a1803df08f44-9217ad501d1mr303020276d6.47.1796040153958; Mon, 30 Nov 2026
 04:02:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Peter Robinson <pbrobinson@gmail.com>
Date: Mon, 30 Nov 2026 12:02:22 +0000
X-Gm-Features: Aa3M54pHQBAmDCQcV0Z6LmCNaMiNNngoeemCqWdjSTdjnakoSwVgo0sHdALgGUI
Message-ID: <CALeDE9Nx3heHufjQ0Y+JyVYXL=5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com>
Subject: Pull request: rpi-2027.01
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Content-Type: multipart/alternative; boundary="0000000000006114c506617d2f1a"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TRACKER_ID
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006114c506617d2f1a
Content-Type: text/plain; charset="UTF-8"

Please pull the updates for the Raspberry Pi.

Updates for RPi 2027.01:
- rpi: pass the bootloader node through to the OS devicetree
- rpi: set boot partition from devicetree
- board: raspberrypi: rpi: add nvme to boot_targets
- configs: enable NVMe on Raspberry Pi 4&5
- dm: core: try harder to find a DT node for DMA constraints
- board: rpi: Move discovered_ram_size to .data

The following changes since commit:
dfcfc4c9f78d1743f490a497082a4ec8e058aae8

https://git.u-boot-project.org/u-boot/custodians/u-boot-raspberrypi/-/tags/rpi-2026.07-rc1

--0000000000006114c506617d2f1a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Please <span class=3D"gmail-il">pull</span> the updates fo=
r the Raspberry Pi.<br><div><br></div><div>Updates for RPi 2027.01:<br>- rp=
i: pass the bootloader node through to the OS devicetree<br>- rpi: set boot=
 partition from devicetree<br>- board: raspberrypi: rpi: add nvme to boot_t=
argets<br>- configs: enable NVMe on Raspberry Pi 4&amp;5<br>- dm: core: try=
 harder to find a DT node for DMA constraints<br>- board: rpi: Move discove=
red_ram_size to .data</div><div><br></div><div>
The following changes since commit:</div><div>dfcfc4c9f78d1743f490a497082a4=
ec8e058aae8</div><div><br></div><div><a href=3D"https://git.u-boot-project.=
org/u-boot/custodians/u-boot-raspberrypi/-/tags/rpi-2026.07-rc1">https://gi=
t.u-boot-project.org/u-boot/custodians/u-boot-raspberrypi/-/tags/rpi-2026.0=
7-rc1</a></div></div>

--0000000000006114c506617d2f1a--
