Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CBE606A32F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Egb2o5b7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a5b+9i7P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZFdy+Bt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2DF1481107;
	Sat,  5 Dec 2026 15:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIXWAUulMjSr; Sat,  5 Dec 2026 15:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 757FE81EB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486303;
	b=a+nYtrwk+mwwHQaKbYN7wPfFIg+79aF2Iu56IHd2g7k4SsgkctN6exBEKt3MDgEVaLxs
	 /BPHCnWmlJC6C4a3ktUBdG1Z4KDvzVAeet8S/5/mD2GUtYFwcbxL0Sa2BKVOX2sho1+A2
	 GKW75lFv7qbKs0yQIzQ9yLLyCR0SopRw8WmgeItO8BFRgZHJxUA5SKrJXRFBxKZjYsKeU
	 9cQqvM7rtg0qAfdYWMZWgFy7CeF/bsqw9kyFthmnGJLfQbqNXRnSsyRM+i8nqwAtxBew9
	 2qfV+yz0SxEEn8r0i5gonNBbMwiRMecrqCqwJ7SANbKNyQXrlgXFSTsuX9v7SZaW6ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YNEb0lP6ccER77geUNz25g1cS0T2z8eiy4tBR4i+gvo=;
	b=mT8ld6Mo2R0yx1o5xFcx/N2X/HN7N/wgIhZHYcBz5AQHbUJCRrr4pjpedsUCpsQf/pIe
	 zA/LcUykaycGqnnaAE7AEvtNMpc4pM2BNev5VeWLKWRihZtjUfGxHsXgYreBBSKZE3ZTm
	 mkf/DG8V62U/1qVZxpXx55vbtfuKH45B5vbfRU3v6jPR+b4ih3jPSAkl+AERuV8sMIHOH
	 4wn9jdh40FhN+JpjtXzAdn4+7oxxFGWFvJFc075DXXq8C4umWgtV9EclUNxG/25RmJQKQ
	 41OrlUJ6CtYByBzf2xofX/Sbla7Qk1wNqfO5jZKG5qA8inHHZ/lUqWID9KjZIcWtflw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486303;
	bh=YNEb0lP6ccER77geUNz25g1cS0T2z8eiy4tBR4i+gvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Egb2o5b7kY9uRaeQCnbX/Hvw56PP9hzm8GoCN6ichkr2BlADhJ08RegQr4RguNw5y
	 v0MX3L9UMfUzFCePwiL3Pk1SYk72tCSRSU2b5dJsZUzdWfkTnX8CzJpM3F7XmpUOyy
	 U3RGJh2+GnchfIPkJssfdyXb8HUSmzWMoaOsE31RgbCP5XEQcyDL3BKfrVXyNS/rcj
	 SSfXdImq6dWKXbN6do5s2XEH0jRUMA0Fyn8esO9hq189caKiHsMI33q7e4S2SB4C78
	 RyDufN+RJOYKQPKEViIN+i7E1O9SvpAdexuJV0dHtZ1bFOivwLmLCYcTrKrr8ZzgB4
	 ilY9fLJWRmNOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 757FE81EB0;
	Sat,  5 Dec 2026 15:58:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E00EBE0
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C656160658
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5iGrJmotXtfZ for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB1FF605E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=a5b+9i7P; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=BZFdy+Bt
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB1FF605E8
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:48 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B596UfX2257344
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YNEb0lP6ccER77geUNz25g1cS0T2z8eiy4tBR4i+gvo=; b=a5b+9i7PRowT3DRS
 jDFyv3W9oKCH77REvtEIyqnzqUw/J7sAr1EzNGACqpOHDC46HyYCp2ggS0zwelqZ
 brY9B0RKgNyU9ofXmqeofRDYB9yC7TZizbdD7EsFlcsF+2SJcQKgUM7XULEq698a
 4sD3A2THfApZgTihArSpzIxrIsXXHfv4hND8o2b+RnjGVX33fkU1kZppg9WGkACa
 YO0nnR94u1mhyym3tObqr3Zisk4lSdybc/9cf/ifXC5ubIXYPFvTITfTHsUM79tl
 K8DlShYc1AdxWoBu7Z33bucJjcc4vw0MlBlblvztblRvB77I+rtTwvz3w/xaeBba
 j+MKhw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh0sm2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:31:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38355b03cb8so658571eec.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470307; x=1797075107;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YNEb0lP6ccER77geUNz25g1cS0T2z8eiy4tBR4i+gvo=;
 b=BZFdy+Bt+kOF7BuN83Sk2juUkZdHVpLDYf3nJbmjBPH6E9NF3lj47P2sIs2LO4lQZX
 ByM/aAA2/qCDc5xM+OrSD73u1jUB8LZhV3zIXYSqagd7pb44hmy8DUrvqtNR00y9Had5
 iS2CKUxUADPDELTKLTTRyTEuIwup3rAVUZWCVkXauNfx990u2zfdEeWyF5bcpM+lVCGl
 LhgdAG1djpnte+TMgs3jpa7AhAQF3wb5+3fHYxXudexrMl58M5I0vKCDnQDEi5Ikz7An
 waumL8/s9wc2hz98+OW4nt+SCVx3/yC2B5hjxTmuOdaso24Up0i/GSjxhJZ5YCNVrr7W
 1fqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470307; x=1797075107;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YNEb0lP6ccER77geUNz25g1cS0T2z8eiy4tBR4i+gvo=;
 b=ac2Tc8XLnFgrppH3EZ1+PO8HKqofqtgGDOoeqrER+VtH2HtrdCM9TyeNaC9HTHCHps
 VW5T8AZv9+J87mta7yzJVmAQMKPa9ahzQ0NOyxDWQ9TnIcz8FzI1MexN6U6EfXbgrZdR
 eeQ2DKJ4iTIzj4dMGpCNArW1IM9b7bYwPFSAu7JXVQsxXI/7ZK+myqF3IKYeRabXURrP
 B4dWDZSbQ+zraZtJY32GmRHuRQnG5HtwLBBa8wB0GMBHzMevaiMISu313mA4MpdsUiwD
 njqEyEkk9hgrJuHRF7KsjAkQdDA1RPmafDEl73U770kQHGR4+Xa8cx1URWBi3aeHM9M/
 EGNA==
X-Gm-Message-State: APuU4Z9mou6/OUh7jRJyF21Zeq2NjWOtXOptJEV7fLMjMoNut/b0rDUb
 mtfOo0fXNMwwA+gTL0AFXWedxOeLRtIOyYpmz7okVfaqfU9aEbh6rZbF4BtA5xcpe///GWbz4W2
 rUfXftfTNzxIHwILTbsCFZsuVoIuhymTjgGRI6cTVzOpSHJB6dkFMjVAfdrXAs1f9Kp3T7/Y=
X-Gm-Gg: AZFdTZdu6Zlcw5kdYH3iKGg5UDACkMyk7zlh6cojruOv2rQ0OfBX69/BLz0ecfcDECf
 b9bMbKXvuP/1qaSQB7selxkWXDG+8YtOpsfQqqaJnKjKJYHjbp9OwgIH10rZjNe0wcP/bujEj7a
 8fFkhvp4Ui5tq9SgLOPK45qR2hQ32xSxVL4Py1sRtAoCNssHWts0pcbW4XKeCoRsT4khXxPtP2O
 O4Fcx8PQ5wZcz7aIhpMVORylNCrD+exJGioS/QG+lvT+raDR12NNkKRKRxUrxD+j5Q0zB6VPZYn
 4WTj3prTK7MBYY7PbOmjBqdR1Y2MvCwGRSuLzz+Ysi7Ji71SonTfNNB7ru8vV5ICSWbJCtNSpBr
 Qo+Uv+6hwMYeECOj0Hv0pDqgPSPH61mlSiTyldAUC2XJUBMhDnLjtqx2YBywfEqvd2fBge+EwRK
 42SSqFiFLP/4YxFLWuKslNPbxx6Sq0d3FQKjLShMW8yqsJ5YgpAehvm7DiiPgxjoFTgQGXIK8IK
 uGCaQ==
X-Received: by 2002:a05:701b:4188:20b0:1b2:6eef:3f32 with SMTP id
 a92af1059eb24-1b5d7239164mr4787236c88.37.1796470307149; 
 Sat, 05 Dec 2026 03:31:47 -0800 (PST)
X-Received: by 2002:a05:701b:4188:20b0:1b2:6eef:3f32 with SMTP id
 a92af1059eb24-1b5d7239164mr4787218c88.37.1796470306683; 
 Sat, 05 Dec 2026 03:31:46 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.31.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:31:46 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 17:00:40 +0530
Subject: [PATCH v5 6/6] spl: ufs: add partition-based U-Boot loading
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-spl_ufs-v5-6-307188d68995@oss.qualcomm.com>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
In-Reply-To: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 David Lechner <dlechner@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>,
 Julien Masson <jmasson@baylibre.com>,
 =?utf-8?q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=5907;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=EqkSppmxHrlXEBbYY8CRMitcIlaP4GA5i5MOOyUIK5c=;
 b=lLU7L9xsrb7IkLkW2UYPWHLOLgU96PQwIIHNGoNjZMVjM8767PbJkXXXgnpbZvEOQdroWMpSV
 sG8uGMIwOMAAUWvoQakKwkl1EfUy0SrrExO4S7Gop5ypNjbmUiXctNt
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX6w+XfffDNUZT
 EIOfozKc/Ll4Ae01rGnjUQ188/FuURSJzHkpjeaz1dCHSidXRHCfy+Iva3Ps5ytKnubfsawF60u
 Uvo2mFtiaaPmJIVb5O5L0PwN4wLIwnNkTDFPKnX67PlFDz3IDRkQw/4e5tntf5ProKyhHIuh3uW
 UGfIuwymk5Al6KYcFChbE4KEbb6SlHO93YtoDixDkag4TC2bqXfNJ4XPIpvFUxP5mfSMc/Ayz3N
 vmgGIDBhYU2X4bloucLPHHJCcypeVKHUozV8wosy3XFjXZ1qHwYZbuJF/VXvAI/SZIHCFuMK1wh
 3tUlW/vsn2eKqlSXSvlUwsooUV7RhSQXoELHJkD1mpz1neVe72MitPUujwch3+NKNb72vhRNk4Z
 J41UmnEtgRcp18dp3kDnoaVjmY01c+0gRWjXUMDcSnhck2cklsNHNeHRboWuzuOxMReiQdhM7Bp
 gcfUAjonJrgA12I9jWQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b13f623 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=0VCDx1MuaT_wgQOBU1IA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 9QU4ANu-jXK-yoxIBy-Rk-3CvCW5FmF7
X-Proofpoint-GUID: 9QU4ANu-jXK-yoxIBy-Rk-3CvCW5FmF7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX4xEIe57dwjLO
 W5C0ias8mPTo/gvvSDI0ciF69aBKmaCNpEuyUYLfQxE4pFOLSgsaf9aAk7IdsQO1Q9Zd00/T+DH
 oCAscvPJ9EDz9fOR5Ejz0TGH+wuDHVY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050045
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:09 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Refactor spl_ufs.c to load U-Boot either from a raw sector offset or
from a named or numbered partition, depending on the
SPL_UFS_RAW_U_BOOT_USE_SECTOR/SPL_UFS_RAW_U_BOOT_USE_PARTITION choice.

Move the sector-based loading out of spl_ufs_load_image() into
ufs_load_image_raw_sector(), and add ufs_load_image_raw_partition(),
which looks the partition up by name first and falls back to the
partition number. spl_ufs_load_image() scans the SCSI bus, gets the
block device and calls the helper for the selected method.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Drop the weak spl_ufs_boot_mode() hook, the boot mode switch and the
  exported spl_ufs_load() wrapper, and always load in raw mode
- Fix the partition number fallback, which IS_ENABLED() skipped
  unless SPL_UFS_RAW_U_BOOT_PARTITION_NUM was 1

Changes in v4:
- No changes

Changes in v3:
- Renamed h_spl_load_read to spl_ufs_load_read
- Simplified partition selection logic in ufs_load_image_raw_partition

Changes in v2:
- Refactored the codes in common/spl/spl_ufs.c to use helper functions
  to make the codes readable and clear
---
 common/spl/spl_ufs.c | 115 +++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 97 insertions(+), 18 deletions(-)

diff --git a/common/spl/spl_ufs.c b/common/spl/spl_ufs.c
index cef1843f40f..2d43ad3c8d5 100644
--- a/common/spl/spl_ufs.c
+++ b/common/spl/spl_ufs.c
@@ -3,15 +3,19 @@
  * (C) Copyright 2025 Alexey Charkov <alchark@gmail.com>
  */
 
+#include <dm.h>
+#include <log.h>
 #include <spl.h>
 #include <spl_load.h>
 #include <scsi.h>
-#include <errno.h>
-#include <image.h>
+#include <part.h>
+#include <blk.h>
 #include <linux/compiler.h>
-#include <log.h>
+#include <errno.h>
 
-static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off, ulong size, void *buf)
+/* Block read callback for spl_load framework */
+static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off,
+			       ulong size, void *buf)
 {
 	struct blk_desc *bd = load->priv;
 	lbaint_t sector = off >> bd->log2blksz;
@@ -20,30 +24,105 @@ static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off, ulong size
 	return blk_dread(bd, sector, count, buf) << bd->log2blksz;
 }
 
+/* Load image from raw sector */
+static int ufs_load_image_raw_sector(struct spl_image_info *spl_image,
+				     struct spl_boot_device *bootdev,
+				     struct blk_desc *bd,
+				     unsigned long sector)
+{
+	struct spl_load_info load;
+	int ret;
+
+	debug("spl: ufs: loading from sector 0x%lx\n", sector);
+
+	spl_load_init(&load, spl_ufs_load_read, bd, bd->blksz);
+	ret = spl_load(spl_image, bootdev, &load, 0, sector << bd->log2blksz);
+
+	if (ret) {
+		printf("%s: ufs block read error\n", __func__);
+		log_debug("(error=%d)\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+/* Find and load from partition */
+#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION
+static int ufs_load_image_raw_partition(struct spl_image_info *spl_image,
+					struct spl_boot_device *bootdev,
+					struct blk_desc *bd)
+{
+	struct disk_partition part_info;
+	int ret = -ENOENT;
+
+	/* Try partition name first if configured */
+#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME
+	if (strlen(CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME) > 0) {
+		debug("spl: ufs: trying partition name '%s'\n",
+		      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
+		ret = part_get_info_by_name(bd,
+					    CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
+					    &part_info);
+		if (ret >= 0)
+			debug("spl: ufs: found partition '%s' at 0x%lx\n",
+			      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
+			      (ulong)part_info.start);
+		else
+			debug("spl: ufs: partition name not found: %d\n", ret);
+	}
+#endif
+
+	/* Fall back to partition number if name lookup failed */
+	if (ret < 0) {
+		debug("spl: ufs: trying partition number %d\n",
+		      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM);
+		ret = part_get_info(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
+				    &part_info);
+		if (ret >= 0)
+			debug("spl: ufs: found partition %d at 0x%lx\n",
+			      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM,
+			      (ulong)part_info.start);
+		else
+			debug("spl: ufs: partition number not found: %d\n", ret);
+	}
+
+	if (ret >= 0)
+		return ufs_load_image_raw_sector(spl_image, bootdev, bd,
+						 part_info.start);
+
+	puts("spl: ufs: partition error\n");
+	return ret;
+}
+#endif /* CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION */
+
 static int spl_ufs_load_image(struct spl_image_info *spl_image,
 			      struct spl_boot_device *bootdev)
 {
-	unsigned long sector = CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR;
 	int devnum = CONFIG_SPL_UFS_RAW_U_BOOT_DEVNUM;
-	struct spl_load_info load;
 	struct blk_desc *bd;
-	int err;
+	int ret;
+
+	log_debug("spl: ufs: devnum=%d\n", devnum);
+
+	ret = scsi_scan(false);
+	if (ret) {
+		printf("spl: ufs: scsi scan failed: %d\n", ret);
+		return ret;
+	}
 
-	/* try to recognize storage devices immediately */
-	scsi_scan(false);
 	bd = blk_get_devnum_by_uclass_id(UCLASS_SCSI, devnum);
-	if (!bd)
+	if (!bd) {
+		printf("spl: ufs: could not get device %d\n", devnum);
 		return -ENODEV;
-
-	spl_load_init(&load, spl_ufs_load_read, bd, bd->blksz);
-	err = spl_load(spl_image, bootdev, &load, 0, sector << bd->log2blksz);
-	if (err) {
-		puts("spl_ufs_load_image: ufs block read error\n");
-		log_debug("(error=%d)\n", err);
-		return err;
 	}
 
-	return 0;
+#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION
+	return ufs_load_image_raw_partition(spl_image, bootdev, bd);
+#else
+	return ufs_load_image_raw_sector(spl_image, bootdev, bd,
+					 CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR);
+#endif
 }
 
 SPL_LOAD_IMAGE_METHOD("UFS", 0, BOOT_DEVICE_UFS, spl_ufs_load_image);

-- 
2.34.1

