Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC131606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EEZI2DuW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8jWG33V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hFsfg0rC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B719C60A5A;
	Mon, 14 Dec 2026 17:07:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9vdcVfpRxvbT; Mon, 14 Dec 2026 17:07:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD236608D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268063;
	b=huOUSh4TP3S9PzWnehW5Dk/3IKoVe695LHS/gjmU6wKl/BvDIbCg/up2EqQmzMAVico6
	 AQsvt4Yzh45bCoshDdnzypCpL4pQa+k4zgD6VyIIvyepa/FBEQm2xReZC/8gGtAcHxg8v
	 L1spG740a/FhZx5ZsV6MHRoAwcPnUdt8KknDHzQKQyrPPcj/0d6PvzzvW7qhN4CQ/CB7R
	 qE7U9rpP/Ztdi29kF0GmacpIhW3IIKInSkf4gI9dx0pH5gUozCDJGVz5/ThVVtHkY6sQx
	 QX1pJQZwZTZV2kx/ssLdaXv07gMfuFx6z/zdy9Dw+s0cU4vaBcCzuglg2E40cl1Eqhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hxU8zQku7AVy/GV0xjaFnMXhuCMBcKD0Iiza1PFNb20=;
	b=oRpfuwrYxGHPvFfwJ6TU2buGNl4W4qy6GqfNgHNyXprpyhcP7f0paKaohnUA7LUBjyuF
	 8j6wLaFJl7vQ1TFwSWHtJ5nwY6CDANOBGJgTNoWutynBdJxo++3+L5/YTI9BURojuQpUi
	 VZIiS5X494fkrIkjbe5EFcFOEuL9M1KMYDvWbC8riVCAZOLcXnIHXeQ2o5mc3w4ASo33l
	 z4dExLwUBDCLS03Rx20/UfUWUbXMWsI/fNRQlJrJScpL2sWjwkvhIZ4+SCCC15MwvXNuQ
	 x9m4U8jn20700bmxZ1d+WNxDwMfVJDJtr7SuQxhPzRBWNBfdZ3mtIJDXjlsRPUMV3qg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268063;
	bh=hxU8zQku7AVy/GV0xjaFnMXhuCMBcKD0Iiza1PFNb20=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EEZI2DuW6HO7o4UD8nknh+KNlIcZ/lQZW9o7QDy2RqfOhkePgra/0uFfWfspxN6sG
	 I2COPwkt0XWVTNdDVWgfzd0GGsTgzG5fic6wvdW4s/VXE+0E1ylF/kfDrk+BfcZUQa
	 q/ZfG5wuUz4ZPYf5Fdia//5ndX7ETGFyCSZVsIflAgAx+8+DElGlMU5AL94PyX61uI
	 i3nk/h6RD3hsMUeVPluEv4KzkM7p2cpMeC9uMQlzDJaBR/KOK1fk5rQC9tM6ZV8Gm+
	 ePoMDSWDr1DBSITGWrxgSjTsxemBTsIMwKM/T5O8m90FQpA1PP+VTtvgltuqPrXd0F
	 jEtPCbDy6fGrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD236608D4;
	Mon, 14 Dec 2026 17:07:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C85BFD3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AE78E80D87
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GNvBbu0_tB9l for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60F1B80CC2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=G8jWG33V; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hFsfg0rC
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 60F1B80CC2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:39 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAu5p1862895
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hxU8zQku7AVy/GV0xjaFnMXhuCMBcKD0Iiza1PFNb20=; b=G8jWG33VK7XJeEef
 WB4tqdUo6ylRgq+72uVD67wgnkoKBMUk4A6hYtDxo7ssKNus6qBKiTesdztRLVnt
 Y8Uz5lX052+mblLNHEl/lypwei7LZO2eHDCQtOsf6KrV6mziSULI9fyt0aVDhYRH
 Q6Ej6kc01O7Gm0KKdELIS+7DRIvQS8yNEtk9Sx173YD5o4mlAQ2A2UWV6+2MWD4p
 3fwTFQTEShKQstxthlBgoqWbKu921Nz9UxU8fOqkiyLqa0afIWTOtdRW6zKFVF1+
 ijm4ydRT0jHZgzsPbWrmP4/ikBfvkzK4gLh8UY+P8YbgC2PgURuAXocCY+rvS8Us
 UWgSPA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f9fd1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:38 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e052d513b9so2455027b3a.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268058; x=1797872858;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hxU8zQku7AVy/GV0xjaFnMXhuCMBcKD0Iiza1PFNb20=;
 b=hFsfg0rC4qacsHO2cxMlzKJvT0SFc2aYzeVV2b9hmEgOhgHidD9RJpxFyjButsvRlg
 DHTLdPBjoWXb1mT+nnbbl8c20Ty99WFehJUIQtb18R0SRpM6kM2Ro4FeUT+OjicD1BLu
 DDQHtZyJmxbYV4Jycy7DR67tY2pm4FKLFDwwW2ib23YHAUkKWNxmFdQjDhhlQUlVzv/D
 nd4rbFcncAyKmjSN2O1NLHUpy1a7cCIaWjhur9LUf6FeDl8keCFZc+JlYMHTBplXR7D5
 hu6Q+44BUdcgQapQqqJi5JXqTozB8zh7iYRCWX+/mbYbzj0L7lm+ZWCAY7nBJ3auWKGn
 NYlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268058; x=1797872858;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hxU8zQku7AVy/GV0xjaFnMXhuCMBcKD0Iiza1PFNb20=;
 b=BZzcQo5dSWLCN+CZUh+7eccHR54qfpXOkqXK0DUqfl5K0ay+s6zEOwXsI7hd81Nwgb
 bX+FWKGvnyzCJFizoHLuuEFro0pMaA7VmptV1V6ZfizMMZhHSKkf8coEyKD4bSOXs5d1
 X/th5WwrNLsKCgcHJWC1oDStAsRoS+AJVmO6ltpoSN7kM2uB9gsN6PtBQ7h/kjGvOnR5
 PRnJMMtDNBec4rOti6lP1aVAD4dB7dclVA7pZcl+rJS84y2IcyNvWufDTWwxVUvjnvi1
 viQ7tXsFR7mM1uXwSjgLScjtzVTSNEtwmN0v7x89a0sFJa/oyf1pjcK0Dz/wMvygZltM
 zJkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFdZ/RkNEVTsL/THhmslr69Ei7LoMxMttSPOFIzZGiCTLNu7FEoo/4psQZKtV5Ag+x9fj/8Zs0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG9s2a3bOHH9yKTUco3lWD4Ze/OKcFIw7+A/uH19+DC06B3b3sI
 WjwWjztaXos4oloyxIWMBo7ArIXSrIhKgbN3+OtD2nEtzG4wtmBV5Sj613Khl2V7o7V3pRT6g7K
 isxP1LF6ksjV03qOiPaD42BEn8K/kBsBabZjHx1Tz/xJEaZJjrH0bpCoO/ojomfq9Sao7Mqc=
X-Gm-Gg: AZFdTZdmQFAxef5jHFV16o9JjvIAiwlOX6qs9ZpRJIn1J/YiVlb0/xAi0RJaL5Uw6fz
 RMVIF8UybHNVafUkyH1KDX25DbOcLtt6smuu1Eze+IEFYg+jSFsBKIO0dMY4sW0/eh7uXZD5mK7
 ox6bdMCi6Rtq1HjeelDrnS1bQYEsqzQDAXTEqcJM2RW/3EOaK9F9Kgxmm+9D+Q6PkqNpscZqh+e
 B1dSrsDj0fmAYTDPYNDSITqzh0RmRn1d5KV3yh/8IUXvrsVMWdMXrZIWHE1fqhG4j8i99Gb4p1g
 JT63miZ+xP/4kt1WZykpMir+UM5bSNee+Mwogovv+HUcdiQqGG2lF/IkrSnHqJFgDWo2Wa2f+1J
 4r6YeEmC7wRNGvirN7VziPa4k6nnQT0D3s1tD23CN2pqBzkVIJOFrXqMWfpHa6hQz/YNrfanKrm
 1YTs9cJMBuFPANz5M3YcFB20SSHa0R+/aEpyLnebNdxSIk9ebUMPR9buSzxZyIagDRjMG+gZpGi
 cOL
X-Received: by 2002:a17:90b:3882:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b8e9fc13f1mr5063883a91.17.1797268057628; 
 Mon, 14 Dec 2026 09:07:37 -0800 (PST)
X-Received: by 2002:a17:90b:3882:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b8e9fc13f1mr5063839a91.17.1797268057041; 
 Mon, 14 Dec 2026 09:07:37 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:36 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:13 +0530
Subject: [PATCH v4 3/7] fastboot: Add GPT/MBR partition table flashing
 helper functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-3-645c4b448c2b@oss.qualcomm.com>
References: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
In-Reply-To: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=7078;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=mSVWSfa/28q/ka9ucvIojSxkk7xuDbT6sThc31cOjR0=;
 b=lJXyTSgLG11Nl8LW8XPlnOOQBnkwHjSdtsMqcAWjQel2KOulNVxtYV2MQH680A7X+lNAU0kN+
 ur3KIOQsXFcCTMa2BDRo9WrqzoTCHwk7Ongn17P9HcuMLDbXT/Xrb51
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXymtHcGtfAjPx
 d5GJP2rxBfrxxroJ9xa1200Pl++UOPMt8AiQOv0rrwTVZA4+DEEHWC6uukTJ7pdoTzA1/GB3XGw
 kKwuugo1+qeBoQqIHBavX5BbJOBBtbqomoXsXaD3x8+QsQMJG1uiSH83oNnTdTxLC74mm5IoGie
 leJLblDoGj0Bc2xKtvNwYyGRmfqNdIXJs5FnwObjCdRqEe8yv0qCl1FygprAQQdrDd+qL6DVN/f
 CTG2316EynZauNE0JoS0WQ9h6zUlse8NURGeDvt9n73pnW/t74HwaD/TSpvMz1Cq1KhzreBCK6Y
 R5LjCs6oRppfqOPV+QS6e8dKe3QmWgN3oGBzkdNb55cw/LIZeo1gj3PIby+oQYBNAnYntZ7TB6W
 UcEkIdN3eiC73wTCy7WVQ9yJvdN7edDtq6Hec3HPgR+rd+b6AAaGIJ7pZc3+DCpU/li68YToVpg
 nE9zj7IvBP43b+nUd8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXxp7cXoj/+BFc
 WeU5+d+SK+q7N02WCb8bImgVQ5J9sxArdy3eMcy93yhsuZcyokhk28VAA3rf6l9RcQFGTRJJXcH
 lE2MpQXtDNqFQWzchN0Xkc7VmTrZPwo=
X-Proofpoint-ORIG-GUID: gkvT_IDHvUBUhvS7gYm9KmltnTEIQGFS
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20225a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=RhEiN_cNlTpCOHLWfbEA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: gkvT_IDHvUBUhvS7gYm9KmltnTEIQGFS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140068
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

Move the GPT and MBR flashing code out of fastboot_mmc_flash_write()
into fastboot_block_flash_gpt() and fastboot_block_flash_mbr() in
fb_block.c, so that the block backend can use it too. fb_block.c is
already built for both the MMC and block backends.

The helpers take a block descriptor, and fb_mmc.c still gets it from
fastboot_mmc_get_dev(). The code is moved as is, so the messages only
differ in the function name printed with __func__.

Convert fastboot_mmc_flash_write() to the new helpers.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- Only move the code. Sharing it between GPT and MBR and the message
  changes are now in the next patch

Changes in v3:
- Pass a block descriptor to the helpers rather than an interface name
  and device number. fb_mmc.c keeps using fastboot_mmc_get_dev(), so
  the DEV_TYPE_UNKNOWN check is no longer lost
- Share one validate/write/rescan function between GPT and MBR
- Move the helpers from fb_common.c to fb_block.c, which already
  includes <blk.h> and <part.h>, and rename them to match
- Drop the interface check from the helpers
- Drop the __maybe_unused on fastboot_mmc_get_dev(), no longer needed

Changes in v2:
- Newly created in v2
- Adds fastboot_flash_gpt_partition_table() and
  fastboot_flash_mbr_partition_table() helper functions
- Update fb_mmc.c to use these functions
---
 drivers/fastboot/fb_block.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/fastboot/fb_mmc.c   | 45 ++++++---------------------------------------
 include/fb_block.h          | 26 ++++++++++++++++++++++++++
 3 files changed, 76 insertions(+), 39 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 9607bbfee65..c8f80c86995 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -339,6 +339,50 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
 		fastboot_okay(NULL, response);
 }
 
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	printf("%s: updating MBR, Primary and Backup GPT(s)\n", __func__);
+	if (is_valid_gpt_buf(dev_desc, buffer)) {
+		printf("%s: invalid GPT - refusing to write to flash\n",
+		       __func__);
+		fastboot_fail("invalid GPT partition", response);
+		return;
+	}
+	if (write_mbr_and_gpt_partitions(dev_desc, buffer)) {
+		printf("%s: writing GPT partitions failed\n", __func__);
+		fastboot_fail("writing GPT partitions failed", response);
+		return;
+	}
+	part_init(dev_desc);
+	printf("........ success\n");
+	fastboot_okay(NULL, response);
+}
+#endif
+
+#if CONFIG_IS_ENABLED(DOS_PARTITION)
+void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	printf("%s: updating MBR\n", __func__);
+	if (is_valid_dos_buf(buffer)) {
+		printf("%s: invalid MBR - refusing to write to flash\n",
+		       __func__);
+		fastboot_fail("invalid MBR partition", response);
+		return;
+	}
+	if (write_mbr_sector(dev_desc, buffer)) {
+		printf("%s: writing MBR partition failed\n", __func__);
+		fastboot_fail("writing MBR partition failed", response);
+		return;
+	}
+	part_init(dev_desc);
+	printf("........ success\n");
+	fastboot_okay(NULL, response);
+}
+#endif
+
 void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 				u32 download_bytes, char *response)
 {
diff --git a/drivers/fastboot/fb_mmc.c b/drivers/fastboot/fb_mmc.c
index faf345fbcbb..289f1046e19 100644
--- a/drivers/fastboot/fb_mmc.c
+++ b/drivers/fastboot/fb_mmc.c
@@ -397,26 +397,9 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 #if CONFIG_IS_ENABLED(EFI_PARTITION)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_GPT_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (!dev_desc)
-			return;
-
-		printf("%s: updating MBR, Primary and Backup GPT(s)\n",
-		       __func__);
-		if (is_valid_gpt_buf(dev_desc, download_buffer)) {
-			printf("%s: invalid GPT - refusing to write to flash\n",
-			       __func__);
-			fastboot_fail("invalid GPT partition", response);
-			return;
-		}
-		if (write_mbr_and_gpt_partitions(dev_desc, download_buffer)) {
-			printf("%s: writing GPT partitions failed\n", __func__);
-			fastboot_fail("writing GPT partitions failed",
-				      response);
-			return;
-		}
-		part_init(dev_desc);
-		printf("........ success\n");
-		fastboot_okay(NULL, response);
+		if (dev_desc)
+			fastboot_block_flash_gpt(dev_desc, download_buffer,
+						 response);
 		return;
 	}
 #endif
@@ -424,25 +407,9 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MBR_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (!dev_desc)
-			return;
-
-		printf("%s: updating MBR\n", __func__);
-		if (is_valid_dos_buf(download_buffer)) {
-			printf("%s: invalid MBR - refusing to write to flash\n",
-			       __func__);
-			fastboot_fail("invalid MBR partition", response);
-			return;
-		}
-		if (write_mbr_sector(dev_desc, download_buffer)) {
-			printf("%s: writing MBR partition failed\n", __func__);
-			fastboot_fail("writing MBR partition failed",
-				      response);
-			return;
-		}
-		part_init(dev_desc);
-		printf("........ success\n");
-		fastboot_okay(NULL, response);
+		if (dev_desc)
+			fastboot_block_flash_mbr(dev_desc, download_buffer,
+						 response);
 		return;
 	}
 #endif
diff --git a/include/fb_block.h b/include/fb_block.h
index 8bbe58d4ff9..8f5b29a8f8f 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -97,6 +97,32 @@ void fastboot_block_write_raw_image(struct blk_desc *dev_desc,
 void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_partition *info,
 				       const char *part_name, void *buffer, char *response);
 
+/**
+ * fastboot_block_flash_gpt() - Write a GPT to a block device
+ *
+ * Checks the downloaded image, writes the protective MBR, the primary GPT
+ * and the backup GPT, then rescans the partitions on @dev_desc.
+ *
+ * @dev_desc: Block device to write to
+ * @buffer: Downloaded GPT image
+ * @response: Pointer to fastboot response buffer
+ */
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response);
+
+/**
+ * fastboot_block_flash_mbr() - Write an MBR to a block device
+ *
+ * Checks the downloaded image, writes the MBR, then rescans the partitions
+ * on @dev_desc.
+ *
+ * @dev_desc: Block device to write to
+ * @buffer: Downloaded MBR image
+ * @response: Pointer to fastboot response buffer
+ */
+void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
+			      char *response);
+
 /**
  * fastboot_block_flash_write() - Write image to block device for fastboot
  *

-- 
2.34.1

