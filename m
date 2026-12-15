Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0265D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ss6cpgNn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CesT1gZz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4Hw0DxF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D192380F43;
	Tue, 15 Dec 2026 13:19:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XVUur9jnlOMO; Tue, 15 Dec 2026 13:19:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC5C380FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340767;
	b=fyVHcEDxWyur+GOwYUxCzqCPvnkNKBCg7P+14KAWElTwoE7nsz3H4uWBoVKS9g+d+Lw3
	 vyDNu8v+3YnXNsDRnpGi2VXoBOvTg1TOYnXolbvF0nEesLr+vR/KLUuiimr99MNVjKHYR
	 6ZKgNuvaMEdeEzbJxcEYKGvg2UP86EQPoL7hVIj8C5ytBJ2lEbZVc/X6m5fmCW0Ne9gk/
	 s8DQsHrMvQtHB112oOGEgKI0WV4/gzmJarvNRmVNu0GOTfljgyIXurBGolEwn+I6pMf4Y
	 g+isTg/LBRMGwTszfR4CFwqCIIeQKolQxkmBy/PyXQMGsJ7bjlRQGuPWgxDsCpLWWuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oEmfpZeKC5oxcqItPHBD/LRng86HNPmmgQo48cDTmGc=;
	b=nKpGaESDaAgfybs1CXEJxU7n5ZHGahBrO/w3hO9h0A3wEr5OvWUtyEhMfh7+r38+TZRD
	 dcMJKEduxLUGM8VZmyB3Fap/+QI2O6F5pRuPWssiaa2pzl5knsqcdGzJ9WwqmGp8YkSPW
	 GNW/k0NdhYUZcgUeGi8Zu4ghvKYqpVlL8eXaylVnnM+eit/pO39K0k9HyMRfxph49W/YI
	 Uu4Ltl4tvFqlpKYnlzD6CKreqQmaxtTcPpUwUTSoR7hkAv0+NR5McoAbzRb3jN8BFyGZk
	 mEPb4/vIXqBlvRPqY+G7qPRCUtIUEa/uAI2ULxndI2kpYIqCVZ3TgnuZsA4UeUWVRLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340767;
	bh=oEmfpZeKC5oxcqItPHBD/LRng86HNPmmgQo48cDTmGc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ss6cpgNnaugngDX+uraxqgmsPzDaOYs3AzqueP0kfaSNjhWIQTQFFQhoW0sNPT4dw
	 FXxLDGJ3r8f2PaOtNliJWeI/mpzR+53ZNsiQh3rkdYTm5YIiwggiNIJxdHEXd1JXWN
	 DaCFJdcqCDE0gJIBhxyv7Wt1RgG6szwYx2+j7tQHE+F6i/AMajZ1TsjWi8zTsTMwJv
	 MEsZFzuA+3+qK4Zx731CaGWndrBPjO25MJCG40O3mIWAgjGaEzYPxTj+Kbm474tRNx
	 uiOCJi3NJpjgua33L4KwC8FlepdwM3AYD7p9tgqgwy41mEOiWk8oSil+gY8XO3nYsQ
	 SAwDMfbwUIMqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC5C380FA4;
	Tue, 15 Dec 2026 13:19:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BFE5913C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A5FD5605EF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fROb-7Wt2DC8 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:23:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 643EA605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=CesT1gZz; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=P4Hw0DxF
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 643EA605EB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:28 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF53qun145788
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oEmfpZeKC5oxcqItPHBD/LRng86HNPmmgQo48cDTmGc=; b=CesT1gZz9eIsyrxr
 aCz6AAwtdSBCedVLgQtaM5zKAv9CFfanh46X+q0hBXeEyjTY2KYW/TisK3Gygi4y
 9xaZdsUF72EinsQyBA/amDkja/nr9Y/vX9WP8ir+6qLxBIYANgfH1EJ0175a5+Ep
 KDsuFaq+5qJGNONB5wH1Zs4ahNU67E5exEOUgO74V4si6u8aSRZPhAI+qT2S7jDe
 UN1tLtPwpiAWW9ES9bfrj/yMyh5HNQZrBrPorm/J4wJ9f0JgIDAwQkqgRAfYHdY2
 DCfKh1nduiPpGgOpa1fkbiMxvKUaqbC+ORggfifnib5jVWYSqHos9UWvjzdqjJ4J
 /CcxVg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mg8de-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so745178b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315807; x=1797920607;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oEmfpZeKC5oxcqItPHBD/LRng86HNPmmgQo48cDTmGc=;
 b=P4Hw0DxF/+Qyz3C5DOknutNGSLT1ST8xoOpf1yr4yK5trsBCrBcS/7xcM/KimFJ8qA
 H9dfZxGCG9IsZVR2TEpqdqCc3iNw+P+Tl2hrFysHiYqAktKVPSbpUCyuaJm/XgS66CPq
 bzRNwlpGgl5bqvK2OTrpdIsSrJ+5aXNAdRhlbFnyADdcEjJwMCnqTsjbkar5MEHq1svv
 4dTA0HbXqMjTSAKtTGE8aZvn3w5j1tfujXrYHoPRgvZ3sBadNLyOFJAfBQOX0SygWNkP
 j1Qf/N6RZ6/AlM5gO7/dfZJlVZ3H5KQ8GV4T/UrlqQKwjE1S78yPX6Bedp6gTedd05h5
 rBtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315807; x=1797920607;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oEmfpZeKC5oxcqItPHBD/LRng86HNPmmgQo48cDTmGc=;
 b=KgPYCGi8u3U9ZOK2wQcNsyAShgli0wlMLn3OXcCvSFFTH4Kk7UlcZX6i3yCccFjeG/
 paKLCnEhJd4BOMJqk5+jXPbsymQ2D0rZTOc+PJ9WYXqA7LTek9tXMqubEmFEUEAxdo0f
 4AZmFFweDORUrQBztOijT277+TVEnLKlOUOQ2YyMGrc5K/Akfmdy+2TYCeiG7wZJKFXE
 tapORJxW0uT+fY5cfzjMJB86YIB7vBuiknG9V5QOCG1BL+dhWzrdDNsS90WBNTNEkLh/
 fKCOfY4Yyi3FiN985KhJXYzFhj7+YCT7E12IsRiED1p4fGNu6aO+fyg7leywURBujuaw
 Vmug==
X-Gm-Message-State: AB4q+uGOk4BJfIPK3mqcu1aC963ia2KEeYOuCcxkQoJOlu9U9zcobGcD
 rupFZtHTYD6HwAF+bKcBMfWsRxwAqHL8Ml+UdVV2BrjGZt7fmsXy1VGaEYrjv8HRkgo+eUT+i1L
 /Ga8nAT5A6HFMVnD7ZxhpLk9GPWRc8aiT8tHLYhaGvKB4hQwj52OtcPF49Xkte7pvR+nj2d4=
X-Gm-Gg: AZFdTZdgx8DPfcQN+LwZqmxVYFbmJroLcYOafs8xoq/CNHTfGk68vMH9mOmYy5eNKEw
 ZxdEV5HpISY4WXuUbmO6YKlpfw1ae5LEZx49kMah791VYf0sCGMnFbsKypwB69kkDEXEfYz+GFT
 zZ0bG4yM+FaRPHH9aQwGr5oMrPTIyxg852pxvHKCMdCjxBEoi0vDZBPyQu/r2x+/BT7UgQrthQ8
 3LlrRxJdvh5YNCj/pWnbGQZKm3x6P0O0bQVPNekrQQHoBqOplZi0ddsyVDJWbxFBVtdv9QVPHy4
 FUYsucnrg+zC0Qo21efkknbnut3oBtUTbPujbWxH8GI8UfXDhTSXeoIeBeolEBfzdOb/eIjefLF
 3RSrWeDyQjsYRwOZg+XWhWcYGRqfqkxMobSPJ9j/+fBzz3fggav41VmL7cEtQ3venjULEKC4M1A
 cXZBYewFnpfaKYV+B5ZAwd+pcYuGzLZGKc5Ip4zTq18M6ABBDNkMDBFG9yhaWDUp5OH8J8yak3M
 5KE
X-Received: by 2002:a05:6a00:194b:b0:8dd:38ac:1923 with SMTP id
 d2e1a72fcca58-8e9e9047b66mr6499010b3a.17.1797315806384; 
 Mon, 14 Dec 2026 22:23:26 -0800 (PST)
X-Received: by 2002:a05:6a00:194b:b0:8dd:38ac:1923 with SMTP id
 d2e1a72fcca58-8e9e9047b66mr6498988b3a.17.1797315805885; 
 Mon, 14 Dec 2026 22:23:25 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.23.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:23:25 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:15 +0530
Subject: [PATCH v6 6/6] spl: ufs: add partition-based U-Boot loading
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-spl_ufs-v6-6-4059f4af7bfc@oss.qualcomm.com>
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=5647;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=1CavhnP9c/KDAZpYmSBP06ql539IsnHRg19/G95UwxY=;
 b=6eIzqjE3XYuduSm1Ws1Ka2Vebn50KclFNdJ0yG1GniCYoSULjJdoqjjOGU94YYB1vTrfDmmrk
 iSaFIwmDqBeBtZWsU6qf4xgZu7JyrMWkkEkGf3sbvpm5dc1Ifrc59C2
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: OgT2tVrDzILk3a623ZSD2QGFPsARwmqY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXw8Lu2RpsoxDn
 C2SRSzU+voHz+Q0xoCh8etDjznJmeV5WKBkR6GY2Tvtrdb7BKnkHTJkQpmuQ6gRgonIwRswz6+d
 GQNjT/hxVJW2rmn4pYRGnnO8MxWZoTDqgtbOxdhPlKArlOBdCCLHMNZwgSyleJwJGrlLck72R9F
 2zj6GxkgDiETOh5RqttHltlrQky52It4KM29sHAOWuQLQ/2YfTXcnJ9cB0vVIo5x5pRbUsXEzh4
 zwTidbX+PPrgb77dMTxbD+saT3GIDVo1/RHG7Oi0NUR9iJ4az/ybQz8NOg1WW9GuGYCRwvpWys6
 A2dS3YtUQDT9tuO/Jf+O+ZY64GKifRAi2hHNUxhTIG0Xo1kPAuBVqld1xERAoUU97ahj+KpVFjt
 BWmRDlocbxAgvlhfOgmtoslkOeDsl34ytYijOanezZ3VT9Ira2HNYUJuWw54sCr5qpolTZoBxS2
 4sw/CDo3mPBGsHRC2BQ==
X-Proofpoint-ORIG-GUID: OgT2tVrDzILk3a623ZSD2QGFPsARwmqY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX3eRFzWyIu1Ty
 kwD99tGYV47uQjHA9+RmIu9Qd1G7VYVHkjJr5f927eAwKRXdeQeTQnYi+zUkzWtfK4N1v/WX72x
 Sl/F+fzhT0Q3BbtvnLd4kKGS94977zY=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20dcdf cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=0VCDx1MuaT_wgQOBU1IA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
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

Refactor spl_ufs.c to load U-Boot either from a raw sector offset or
from a named or numbered partition, depending on the
SPL_UFS_RAW_U_BOOT_USE_SECTOR/SPL_UFS_RAW_U_BOOT_USE_PARTITION/
SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME choice.

Move the sector-based loading out of spl_ufs_load_image() into
ufs_load_image_raw_sector(), and add ufs_load_image_raw_partition(),
which looks the partition up by name or by number, as selected, and
fails if it is not found. spl_ufs_load_image() scans the SCSI bus, gets
the block device and calls the helper for the selected method.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v6:
- Look the partition up by name or by number depending on the Kconfig
  choice, and drop the fallback from name to number
- Drop the dead #ifdef around the partition name check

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
 common/spl/spl_ufs.c | 100 +++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 82 insertions(+), 18 deletions(-)

diff --git a/common/spl/spl_ufs.c b/common/spl/spl_ufs.c
index cef1843f40f..b44fe5da38d 100644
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
@@ -20,30 +24,90 @@ static ulong spl_ufs_load_read(struct spl_load_info *load, ulong off, ulong size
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
+#if defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION) || \
+	defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME)
+static int ufs_load_image_raw_partition(struct spl_image_info *spl_image,
+					struct spl_boot_device *bootdev,
+					struct blk_desc *bd)
+{
+	struct disk_partition part_info;
+	int ret;
+
+#ifdef CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
+	debug("spl: ufs: trying partition name '%s'\n",
+	      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME);
+	ret = part_get_info_by_name(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME,
+				    &part_info);
+#else
+	debug("spl: ufs: trying partition number %d\n",
+	      CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION);
+	ret = part_get_info(bd, CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION,
+			    &part_info);
+#endif
+	if (ret < 0) {
+		printf("spl: ufs: partition not found: %d\n", ret);
+		return ret;
+	}
+
+	debug("spl: ufs: found partition at 0x%lx\n", (ulong)part_info.start);
+
+	return ufs_load_image_raw_sector(spl_image, bootdev, bd,
+					 part_info.start);
+}
+#endif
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
+#if defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION) || \
+	defined(CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME)
+	return ufs_load_image_raw_partition(spl_image, bootdev, bd);
+#else
+	return ufs_load_image_raw_sector(spl_image, bootdev, bd,
+					 CONFIG_SPL_UFS_RAW_U_BOOT_SECTOR);
+#endif
 }
 
 SPL_LOAD_IMAGE_METHOD("UFS", 0, BOOT_DEVICE_UFS, spl_ufs_load_image);

-- 
2.34.1

