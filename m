Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCACA606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nyeM8kAo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxLuAr2N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvNhTjZe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B30B60658;
	Sat,  5 Dec 2026 15:58:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l-HpPUnu_qfH; Sat,  5 Dec 2026 15:58:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBD396068F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486299;
	b=cXyLig8L1mk81RCqNEeBCVmnu2w8UK1d2uiqPCPj2Uq37UY6sq1Z9ltqJvLK/4/cyTLw
	 RQez+es3/snB/YihUtgcU4hZDdWHNzYw4qF0a+3i5v9yrhCsq0lEYVfK5agDGOxZ5l3ru
	 eA6O3QHuXsJyKQPgwMFLEPmWU4MlKGUv9wTN5Wjr6HamQxmE5OLLJoLda+z8huGEQ3CDt
	 d48nSh5nYS/YtmFHpP2FkgDoqY6btUYBD0LPEqSLl+8jjOKQDlOlr10Fqp5j4TPjpzaqu
	 RezgVPVP9/ai1EHrVVVknhzO9K7RxSBm09g49pH+3LDyK1rQJtlKNz+5Har+j78LYHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ccxw/TF+XKHn6e4f7BanzUeABXcW7Vc4TIm9fe+8rj0=;
	b=Zb8gb0sdgmGlV2b471OVK//PeIJ2FiDOGYyX289QQnlYlT4aFlkcmE6UeOTDRA1apl4J
	 lE1ERV3PN2ERROKbfBS/EbkoagmRB0i8Ar+Yc8EzS3APUxrzEJUHKa6QbGomKj4GfFgC+
	 H859sCRJn0bcBR9LGIILFAwhvBxTItClkMzhKsC8Pre1PIktZx0UrnFKVF54yVz4y0tJa
	 PeySndrJroJmq8/ClF8dSCI8Z2f7u9dUtU2ceevdK1GhdJNbKe+MXZ8jDWfq9y5G1FDgh
	 mmSLC7Ou0WolCig7HkBT1LqujB7fXFmk0qCHtSCNDW4qUavI+0Qluw/ZQ7mmwc9DhcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486299;
	bh=ccxw/TF+XKHn6e4f7BanzUeABXcW7Vc4TIm9fe+8rj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nyeM8kAoJe3BzCtr92Yp9jIcKCShOPQPQzGEPEQTGKzbpluKZ8//PPAngz0/R/ILv
	 b1/QA7JcMQU0mho5sNv75PENuqOwKCtlYfpqDVYPdoVjfvhXTDCCBXMRM8tIaZCIFM
	 OM6iPe7A54QXgmsn1sAaFhGwqHcWQknot88lT7ULqy74dDBGMgJkEzzDcBzIt/ZgGJ
	 yvF0EZujVzCzYAA4bK8P8gVVeCj0Zgji4tN4G83zr2sI1hfihxCQNc3xbTLKxtZaEa
	 XrDrGxmgB1Z170DE6HF7CUpE1LIFe9VTyYyGIz1eSNj3/RPU8AFngTMc70YPWFYhrF
	 JpvdJ58kkLitw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBD396068F;
	Sat,  5 Dec 2026 15:58:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C26036A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E488400AB
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QB6M5oVsxWvs for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:31:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 19DA1400A7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxLuAr2N; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HvNhTjZe
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 19DA1400A7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:29 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B596Cq33762578
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ccxw/TF+XKHn6e4f7BanzUeABXcW7Vc4TIm9fe+8rj0=; b=nxLuAr2NZDHiB3yN
 tOyK2QT/ziwaw4dU0JYJSTG0bCiMwQDQD5vznNOswjalEEM7ZL7ji6qUO9DkkYFH
 qvWoIv/EJnjD8kKE9Vk4dY7R3bx5eXptuEM/aUq7dsAhoq6deNZ3H1KBlmizTxPF
 Qz+dOT9+TqGcAxFBTnXWiKSczQaoLP3GPjEeVV+6C4nWwHvx+enoeh0y3T91P/ds
 JZx08tBMpWa+vzAa8IC0iRNk83iEx9ZY20Ffa1SbQyKexxt9oznBpYHQqKOfZPkR
 yLH+2snOlURkQqOAAjN0umffDK54fXElGqT1W4IbA0ia+xCqQYMWn5vnwegz0kNL
 NsWsXA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshgrfs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:31:28 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d5fe5174so2681002c88.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470288; x=1797075088;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ccxw/TF+XKHn6e4f7BanzUeABXcW7Vc4TIm9fe+8rj0=;
 b=HvNhTjZeK6ejG9y1KjslCscwpN9b5HRqxHbb1fz+xnTPmrcugXYP/mss9oCrikLheI
 gmA+OpL0aRz7ffYxDHj3Ba7hu9u/84L8R1b1OJmUssOEQxdtV0oMrF3f4ngSFByBJRc+
 hozXDe5q4p4JMxNaymQOPPKnqDvyyknBfGU7u85mWnSjqcR4zKNjfgLmoCOb+5JHgs/v
 gG8+qSwWoDqXyDvXMaJ4LBtp62XfFr+zcOGdPgBmYgSjANU1Swiu1m8qACKKs31/BSbg
 02+/orrByHgqF6wzzXC2zCJuk/EvfwMtBpXgd4FY2YXLJUhDOpHyMpzyy5QuOYKE3hhx
 eZ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470288; x=1797075088;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ccxw/TF+XKHn6e4f7BanzUeABXcW7Vc4TIm9fe+8rj0=;
 b=Ptw3Jore4GEq5zSdk4h1mKIXEAJCr4atPRLYHmZAYT/Jxy0Y0SDqOK8Zk1L4ws61Cg
 6hXOMpXbgbNZEDfdOo/fjanDLoiy6PQakpfHJxV2UxrSUW61jCQehlwDlhWiHACLWEMp
 YWR0tveu53Hsuuu+/xGDyMFQ+iCfQ8I1tYVHRhGr01zWOV01ScRTgAMmWnxOF2vXFctJ
 1Wa9VzC2SPY1w497HzriqYC8xo4mboAZivPEYE8aBhJmzoGXejG0uIAhO45eT83JCIGu
 UgOhgN+s4jtrFSI7lZbIy7XkpdtllFCwX3OFSdGWcrUuAYuRarTiGfvLkSXGG+2wWv3Y
 O/kA==
X-Gm-Message-State: APuU4Z+Lp2hKDv/+05p0OKPBVKH+TdpQc77c7ixucg8SuI8kqfGXHsvK
 pf2OoDg9kww/AxWFv3fWNWFujy75mh0Qdg35eqFaL5qdbaYzqAWhwgUqfkc9krpMJbwUquHgcTY
 HlfqnWNY9BfvLDC0C1YSYqV6dncMRW+iSeLm5qqO9N4MkWOrZt+tKOGi4eOpA28sdV0cTEco=
X-Gm-Gg: AZFdTZfvUpWRjxx1s5YM+cvnFAAVN54fozyMMh/rsQLliVK211IowKZyQoOalFN2/NS
 1NbeseQ3WwUkSVXUp2SvyuXyQ12L7eA2bcdk86rwrRO8ufMhXH+K+YU39brgghLgAZdszk13J6W
 BoQtbLe2LTUwU2WZ1m8nE4tvlCVYIn4TkWDGYZtuszOK6nNau15fHRfW4/gBajuALHUiEI90BS/
 bty/pLtsQJPyXGwwSHlnkpLkyz/HY5HsUwiaWTyzsGoZWE/wyZqQA/6ZYQ7atsQKB0ZoGEZfS5z
 p7dfEeqPu+0ExQLJSp2HEROqv33V3u8cNEfqGOwSaq7sEAIcsxrxkTZNf6PIQNBNnNmQIu7BYdo
 +DgSP/70OBDSdZp3AiC8eNouOsziq6Om7htM+kpGyclliuKPcS3C863KaLhkT/8Rzf2k3Cy4dfD
 bTSDlYMbZMTcwVfZWPhi5yKuPWRi34qd+SttxEtII9BEoXKOtPxuJnjGlJbED7ZDddeCos/DLGh
 /o4+A==
X-Received: by 2002:a05:701a:845d:20b0:18d:9eec:e0be with SMTP id
 a92af1059eb24-1b5d705e443mr4414299c88.2.1796470288035; 
 Sat, 05 Dec 2026 03:31:28 -0800 (PST)
X-Received: by 2002:a05:701a:845d:20b0:18d:9eec:e0be with SMTP id
 a92af1059eb24-1b5d705e443mr4414274c88.2.1796470287511; 
 Sat, 05 Dec 2026 03:31:27 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.31.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:31:27 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 17:00:38 +0530
Subject: [PATCH v5 4/6] spl: ufs: add Kconfig choice for U-Boot location method
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-spl_ufs-v5-4-307188d68995@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=3322;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=tRJ1KCVFMz/QATpi9hu9thQDr4th8QBulcDvc/X2HDA=;
 b=snyytn17pToANkA1rhZm927Q2qT7WJ4ROObG9R28nwcP6m6bo2kHinLCD+5OweaEitgv30pAX
 4+r80q2ATZZAtc4rYuH4X9DxdkT5pCNzCCXMl+bxCdYiPCeRp05mWnc
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfXyq2KeFChwmhj
 d5cmA5NLtdlLONsb8WeypUlPu47qhW759WNL9TJXLRf83LzT2+eU801dg0lrZvNeKUKnrsA0RPr
 AY9FRc5yv26UAbyjzzlBe9k6N1SPS6Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX4XqCL4YU+AXi
 Fn3WORgDsAtKqHv5zZ1Gx2TRQBCxztUUQHdzAJ/iBzZ1d0nsGuS49gK+ilC0Dh7SENfUIFlBGVB
 RWATxVJ6FtN0hmvBXzv27xm9eK4uVk3lj8DpLXuKbiftRyXxKQhbSQcXFPPXksZcvYB6MGRMM8g
 rdqCH9296DJ8uXCaa+yOftoz7stQeXsgOpBAiIpX4MFcUV9WHPPsllGhOHKzdN/m1GaLqbFpn50
 kdfOFqsg5yp0CZdWdRpL5D9a/CKtYBgjVT6ueebSvaNiKmJjZtxMqaW9+0QffCr7saTUx2wE+O9
 MoLPfjxWuWUoSebxGXrDTNOKhYBw2gSvupKCJN3EX2WucAzRVWR8JSq0Sh9UNAEE3ifyIeBxz7Q
 ptuPxBDgqUlfU1tMs5ncZDCEzETmrFUdIVUy16lgFOFypl9pM1dnIUMD6P6ckbVtX3UBgDMQ2Kh
 PZc9xI+ryOaX015jtcA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b13f610 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=0MC_39LZJF0Zaw0hVAIA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 0IPvwQAxNjjrFA9iOxWs0afnh1PTuk8j
X-Proofpoint-GUID: 0IPvwQAxNjjrFA9iOxWs0afnh1PTuk8j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the single SPL_UFS_RAW_U_BOOT_SECTOR config with a Kconfig
choice that lets the user select how U-Boot is located on the UFS
LUN: by absolute sector offset or by partition.

The sector-based path (SPL_UFS_RAW_U_BOOT_USE_SECTOR) retains the
existing SPL_UFS_RAW_U_BOOT_SECTOR option with an explicit default
of 0x0.

The partition-based path (SPL_UFS_RAW_U_BOOT_USE_PARTITION) adds
SPL_UFS_RAW_U_BOOT_PARTITION_NAME and
SPL_UFS_RAW_U_BOOT_PARTITION_NUM, allowing U-Boot to be loaded by
partition name (tried first) or partition number as a fallback.
SPL_LIBDISK_SUPPORT is automatically selected when this path is
chosen.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- No changes

Changes in v3:
- No changes

Changes in v2:
- Introduce SPL_UFS_RAW_U_BOOT_USE_SECTOR to clearly select between
  sector based or partition based lookup
---
 common/spl/Kconfig | 46 +++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index c837f831212..a32c5fd11e6 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1660,13 +1660,53 @@ config SPL_UFS_RAW_U_BOOT_DEVNUM
 	  SCSI device number, which might differ from the UFS LUN if you have
 	  multiple SCSI devices attached and recognized by the SPL.
 
-config SPL_UFS_RAW_U_BOOT_SECTOR
-	hex "Address on the UFS to load U-Boot from"
+choice
+	prompt "Method for locating U-Boot on UFS"
 	depends on SPL_UFS
+	default SPL_UFS_RAW_U_BOOT_USE_SECTOR
+
+config SPL_UFS_RAW_U_BOOT_USE_SECTOR
+	bool "UFS raw mode: by sector"
+	help
+	  Use absolute sector number for specifying U-Boot location on UFS LUN.
+	  When selected, SPL_UFS_RAW_U_BOOT_SECTOR specifies the sector offset.
+
+config SPL_UFS_RAW_U_BOOT_USE_PARTITION
+	bool "UFS raw mode: by partition"
+	select SPL_LIBDISK_SUPPORT
+	help
+	  Use a partition for loading U-Boot when using UFS in raw mode.
+	  You can specify either a partition name or partition number.
+
+endchoice
+
+config SPL_UFS_RAW_U_BOOT_SECTOR
+	hex "Sector offset to load U-Boot from in UFS raw mode"
+	depends on SPL_UFS_RAW_U_BOOT_USE_SECTOR
 	default 0x800 if ARCH_ROCKCHIP
+	default 0x0
 	help
-	  Address on the block device to load U-Boot from.
+	  Absolute sector offset on the UFS LUN to load U-Boot from.
 	  Units: UFS sectors (1 sector = 4096 bytes).
+	  Note: Setting this to 0x0 will load from the start of the LUN.
+
+config SPL_UFS_RAW_U_BOOT_PARTITION_NAME
+	string "Partition name to load U-Boot from"
+	depends on SPL_UFS_RAW_U_BOOT_USE_PARTITION
+	help
+	  Name of the partition to load U-Boot from in UFS raw mode.
+	  This is tried before partition number lookup.
+	  Leave empty to skip name-based lookup.
+	  Example: "boot", "uefi", "dtb_a"
+
+config SPL_UFS_RAW_U_BOOT_PARTITION_NUM
+	int "Partition number to load U-Boot from"
+	depends on SPL_UFS_RAW_U_BOOT_USE_PARTITION
+	default 1
+	help
+	  Partition number to load U-Boot from when using UFS raw mode
+	  with partition support. This is used if partition name is not
+	  specified or not found.
 
 config SPL_WATCHDOG
 	bool "Support watchdog drivers"

-- 
2.34.1

