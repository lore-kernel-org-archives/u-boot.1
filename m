Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2621E606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yd4JZeJV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LfydyBXM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hP5yCb8m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFE6C60E79;
	Wed, 16 Dec 2026 12:30:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P4FyGbv6QMST; Wed, 16 Dec 2026 12:30:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EAA3060A8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424237;
	b=K3pb1W4UOHQtfqVLCe+2cq/3Rcr+jDjQl1+qFGWsR42CeKdGgjVTswidZtoYstbUUG8h
	 WmPkee/E3gzvYRP4JJ2QiztgaRzgOMhp3CzVH7KiEFlLyMbxB2hhV0NiRm+3JWV0xLFyi
	 Zjkg8JiJDqQ+p1BqF5w8tnWv/a6mrS0vgZkRh6EIN1mugDXl6fPSA5aefkq70qMuChcaj
	 YKJiudt+Pulre2y1CwK6Gelfz4ptXLhqiLgZEr/PqyIauKALUtygCsFzYH9c/kp/vMfqM
	 DNlRht0toxqemP0+TzxfEqIG2N5t/Kn47sVaoW+OZbcqzKml5aRDt09T3946FvpUhJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=B+hMsy3jWABwIIKlyGAZOQwDS6tGMB3tXMjE4wXh2ls=;
	b=sjXWqgnGkWXwAFXc9380lKkWnK1SppVJEz8ErIRvRiLtXQjmdFkojKFG6oHMYsAgFlE0
	 TYL9VKEhhNBTOo0HsvDV98710h3ch/FpK3ZWMbxMk6jxgWNJCpLKBvBlpKt/l9p7p/31w
	 PzQCJE9KMzNOuy8HoLhsR9Cp+Ggxoc8uOxbDN+kWxnb+wMr56aJSjxrCcOIDuy0bg5nc8
	 C/cxj+eb1b+oPjB65uV3ZRO7BO9TzTlBdvhfCT73014NIAvmWO8UokkzusRN0xGTTpeZc
	 vaPVo/T3HEnLN+H89X+iRAFz/j3r3s4VtdU0HAxx4xMX2JBRIhmrrEknPCQ08Z8J2ZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424237;
	bh=B+hMsy3jWABwIIKlyGAZOQwDS6tGMB3tXMjE4wXh2ls=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yd4JZeJVEpNN55fiM0j2wsVy56B9xEPsy/P5yyyvdOIg4WkIm44jbT0tstOndHgkV
	 jTSsK1RqD74nReFV1W9AjvQ2Y++PkHF1KpckymycsxE0lprW53Km2CyCBcZAq93Nao
	 BoOxunNrQq1AHmZINx2yAbWzaCmnjEHN/8tFy6lZz22xsynJwWcfv4mp1RO0mEIywu
	 16Kg6Jzx1X2MNLZW+QX2fD7psZ3fqdwl0lSeOpwxN3C8NWZgsJ/UNNmtJRiz6/BeHz
	 89WOzKyvhapOH+UPxUIYvSq177p3CWHEo6ew0O1Kw9t62Fy5oIwS0WOUlG7XCNwd7u
	 BPHmm7ccpNglg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EAA3060A8C;
	Wed, 16 Dec 2026 12:30:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9ED44AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E0144069C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tXneEjic-JpY for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:30:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9707F4068D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=LfydyBXM; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hP5yCb8m
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9707F4068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:33 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbht4900188
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=B+hMsy3jWABwIIKlyGAZOQ
 wDS6tGMB3tXMjE4wXh2ls=; b=LfydyBXMuwyRnoLyT/TWQfG3w1wG1inqN+sYCr
 HB/F7+86jCgihHLsCkcM3n0rsnJEKMLAoOyiqOUjyCPwUSgohbrQeimTHOs5pc46
 yD5bHm8i3ZXR4mqqJLYHXrFarpDaibyM6eMkSJuGCO5V2R2E5eUZ/h6lXewGXei4
 7JU713iu5nyCpmtuXaI3/iI2Fp+lPGkp5BWuFdcGihRa7hyCuPXXMIJiJfBhUEk+
 FvSL79l5umlhz7+9WwyvnRPOaiYpuYGL6hzYoIZThwg963oYeyPIA2p+VtNY7OG/
 vMMrTe64Nxk3M6x35IXW6/zbwnljjI69AKalVCgn6OogGQOw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1st8c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so2885268b3a.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797424231; x=1798029031;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=B+hMsy3jWABwIIKlyGAZOQwDS6tGMB3tXMjE4wXh2ls=;
 b=hP5yCb8mkRrAdV2VLDwDKCtzld3wV+ftTt50sFFKlNObiweJ84dmYNOSiOWruhYcU/
 QM+9ywtBVcTRoP0xC4uR96oX2ArtcyWWZx874B89BFjLf2jxrk4TJtoB0GrX9ap3g0qU
 waCcBP7BL2uaIl9ZnV9bSnTbEftfk1RHCCxMiU488JPDW2jGqfiZOkhNmeHSc6fJJ/Lw
 TyiHTd5p7K11hSp5wvs3uf3pRCarXHcg+qohhXxr2xRD/60nEQb+Gn9kNj8+k17FWJ+u
 OOv+vL4wPH/xxHwqxmPX19tnhZ3G50gQP3DzoY/sZEj3HB+jFK09XlVH0DWSlnjBBqYU
 i+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424231; x=1798029031;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=B+hMsy3jWABwIIKlyGAZOQwDS6tGMB3tXMjE4wXh2ls=;
 b=xDoqdwWebmMh/1enkuVptCw25RNPO813eb6Q9KVLs2GZG5U9E/QOpn+Ss0LMB/HxpZ
 fCgUWp3ngFb7Xt+u0QuTjExZUhZXGqYnQFiC0wj9oCNJFxf+g9o7q4Dx0tkd0vHWoySg
 /ciJk/l1ekar0fg7VZVZENTEqdmwQdWlUBOYzPIbrmaJE1zwE6Vy8yTsIGLKIGMSh8W8
 NczbsXmY0ZDIxTVdS0p8oJbsfXFD1hhKTaSWmkCMOsAkaljRoYBke9VgCVsSzAD3Qud4
 obaFR8k16tutNzQBG8jVrS5jEuuGbwwJpx0LmVsampxjRwXkxSIHr9o5wDbkVC9KeOOF
 CdoA==
X-Forwarded-Encrypted: i=1;
 AL+hErFHM6Nb2wsjhWXrVxnOMTYhoXW181/duq3J6X029pOYXesO92J9PAzbVXRQqG+puS6LMQgBJek=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG1ysfgFCg2IzQfJs0nx/mduZ0JhNgaNNQUJPEVTL/PlWq84SSi
 Y2ioCmWkzTF/sH3NMm3Gu+FEt9ro/QTr6TFr5y8erIEVLczJsrLM0mX+OJp/XXUYCE/bVPOj5JK
 4YCKH4b7fJFAfrUvf5iVj+Tgcheb8gc7sihZg2UhoSe5i4X46s8iH4+pk5SRqTcZl2IZtTHA=
X-Gm-Gg: AZFdTZcoerUhLhllqwn0ipe2wPs/HMJjaKm5yhBmrQixtxrcHl4t26hUh+UYl9VvXHe
 NFcwrcs6Erb2hPeWCGFxt2w4owffgiK04VtpPTxzvOsu0lTT0WuFzl/YvA6y/1ncSBoGzjzYep3
 6b+OmS0KyGhMHR7IvQCPqALRV3pQNQkMpha8wVi+Oj3F7G8G55lcTM0uL1HhkbQpCQxNMreefsY
 RUTrz3AfzagF1E2GmPVtXRq2FubFMRZyo3/e4mbjObUKlC6iYnGOKseoWS9Jw9DeMtl8yI2tI61
 s+LNebEOksi2Wia4VO3I/7nuf9lWuZX2qswJCu1nq/vqDVHll7DdAnXwyOoVRm6O69CoNgAlP42
 FsWhMy39L6B9PCRyy/dMNyvfc6oNyNNK/8lyGODP31gnRRu7NIWeExdVJQbgWRBR/JiQJFBTKyg
 XbXejoSWYKSWjruij1jT1w427mkGGrHJY6pu/59iC8tYZ0sIqlPxo4BP2XRnJzrc8+h5Fu8BuR0
 Nw07sF1sQPqDsk=
X-Received: by 2002:a05:6a00:181d:b0:8e1:851a:3c97 with SMTP id
 d2e1a72fcca58-8f0a3421bd8mr1948865b3a.46.1797424231101; 
 Wed, 16 Dec 2026 04:30:31 -0800 (PST)
X-Received: by 2002:a05:6a00:181d:b0:8e1:851a:3c97 with SMTP id
 d2e1a72fcca58-8f0a3421bd8mr1948819b3a.46.1797424230515; 
 Wed, 16 Dec 2026 04:30:30 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a0b9a42sm4919215b3a.34.2026.12.16.04.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:30 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:00:20 +0530
Subject: [PATCH v2] clk: qcom: sa8775p: add USB2 clocks and GDSC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-sa8775p-usb2-clocks-v2-1-eeb8c56add15@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFuEImsC/32NQQ6CMBBFr0K6dohToa2svIdhUcsgjUCxI0RDu
 LuVA7j5yfvJf38VTNETiypbRaTFsw9jAnnIhOvseCfwTWIhj1IhogK2RutygplvElwf3IPBKmt
 UUSLpsxVpOUVq/Xu3XuvEnedXiJ/9ZMFf+9+3ICCcFEnTqqbQjbkE5vw5296FYchTiHrbti/3f
 vdYvQAAAA==
X-Change-ID: 20261116-sa8775p-usb2-clocks-a6a86451e79a
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tom Rini <trini@konsulko.com>, Royyan Zahir <royzah@gmail.com>,
 Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797424226; l=3208;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=A/GjAihiJBmI1hz1amJXszTiaFlCu7eVAye3l9ap6pk=;
 b=JictraheJBQ3y58MtG4/4EUx4T0MH8grnRZfGFezOk4w7nhagl/OIGRaehuK476KiKCLgM2Cb
 CGVAW6HbWBHD6hiHiHZo0fqV4nwffJV3FBZ60D6jvWwiGPe8PpU2jRc
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4xoKsCeBmYc9
 5k6xPnFffk5c88hJurNodxnH0HWvqkCWKfaYC/N7YReHqOJB85q3h5ZI4v4YQPc1DfP5YdHyMXl
 3YZj3xKLE5bKs156F2tJP2AT7+mdD0iW17erik7bLRPgFoeYvQTaW56WIu+GAM8QOJGAlly1mVJ
 FKiPgYPrZSGYbE6SewCLsO2vFRl/nUWHtqhB5wxhZIhsAha/OwrjmwkR6Ykrrbc7lz0JLEXy9wL
 SZy368cuNUUbMoAU48VZ+/0THMGzHt8TABKohGcGF4OZ0wLapl8Z5ymj+DTVuLvlUE3D5Dwk3cR
 wvcF6rMJA1GCYYKRn5Xehtfp4JCKFS3jH5F7Aez7b65YD3uDsabGeAg7stLB573e6lMiJx74TPv
 HuLPHo2Qk96v3NMk1ZpIMh5xNP+lQaMAnQ3J8tsSf5poITswtyGgxLhmgkNQrHDkrWGVJEJViBF
 aSzbdnR9DtNYuc7eNIg==
X-Proofpoint-ORIG-GUID: LBjvdY0GaACu3MSYyBWB5dzY2q6mS8u8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3NY/XHvzM3iQ
 9n/BPHXZuvK5YHN87+1N6OZ+nWn7Lp+q/J0gD4QluFdETV/2fU1OJdvJiLUWbL3maAHOR7qP1s1
 Th2RWmjhYeI6boErD+mnA54QnXm7N9Q=
X-Proofpoint-GUID: LBjvdY0GaACu3MSYyBWB5dzY2q6mS8u8
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228468 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=czNk3-BzPlyBpKFg_OAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049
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

Add the GCC clocks and power domain needed to bring up the USB2 (HS
only) controller.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v2:
- return the requested rate from the USB20 master clock case, as the
  other cases do
- Link to v1: https://lore.kernel.org/r/20261116-sa8775p-usb2-clocks-v1-1-36e28f6d47d8@oss.qualcomm.com
---
 drivers/clk/qcom/clock-sa8775p.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/clk/qcom/clock-sa8775p.c b/drivers/clk/qcom/clock-sa8775p.c
index fa341d05f69..835bd2c4476 100644
--- a/drivers/clk/qcom/clock-sa8775p.c
+++ b/drivers/clk/qcom/clock-sa8775p.c
@@ -17,6 +17,8 @@
 
 #define USB30_PRIM_MOCK_UTMI_CLK_CMD_RCGR	0x1b040
 #define USB30_PRIM_MASTER_CLK_CMD_RCGR		0x1b028
+#define USB20_MOCK_UTMI_CLK_CMD_RCGR		0x1c040
+#define USB20_MASTER_CLK_CMD_RCGR		0x1c028
 #define USB3_PRIM_PHY_AUX_CMD_RCGR		0x1b06c
 
 #define UFS_PHY_AXI_CLK_CMD_RCGR		0x8302c
@@ -121,6 +123,15 @@ static ulong sa8775p_set_rate(struct clk *clk, ulong rate)
 				     5, 0, 0, CFG_CLK_SRC_GPLL0, 8);
 		clk_rcg_set_rate(priv->base, USB3_PRIM_PHY_AUX_CMD_RCGR, 0, 0);
 		return rate;
+	case GCC_USB20_MOCK_UTMI_CLK:
+		WARN(rate != 19200000, "Unexpected rate for USB20_MOCK_UTMI_CLK: %lu\n", rate);
+		clk_rcg_set_rate(priv->base, USB20_MOCK_UTMI_CLK_CMD_RCGR, 0, CFG_CLK_SRC_CXO);
+		return rate;
+	case GCC_USB20_MASTER_CLK:
+		WARN(rate != 120000000, "Unexpected rate for USB20_MASTER_CLK: %lu\n", rate);
+		clk_rcg_set_rate_mnd(priv->base, USB20_MASTER_CLK_CMD_RCGR,
+				     9, 0, 0, CFG_CLK_SRC_GPLL0, 8);
+		return rate;
 
 	case GCC_UFS_PHY_AXI_CLK:
 		freq = qcom_find_freq(ftbl_gcc_ufs_phy_axi_clk_src, rate);
@@ -159,6 +170,11 @@ static const struct gate_clk sa8775p_clks[] = {
 	GATE_CLK_POLLED(GCC_AGGRE_USB3_PRIM_AXI_CLK, 0x1b084, BIT(0), 0x1b084),
 	GATE_CLK_POLLED(GCC_USB30_PRIM_SLEEP_CLK, 0x1b020, BIT(0), 0x1b020),
 	GATE_CLK_POLLED(GCC_USB30_PRIM_MOCK_UTMI_CLK, 0x1b024, BIT(0), 0x1b024),
+	GATE_CLK_POLLED(GCC_CFG_NOC_USB2_PRIM_AXI_CLK, 0x1c060, BIT(0), 0x1c060),
+	GATE_CLK_POLLED(GCC_USB20_MASTER_CLK, 0x1c018, BIT(0), 0x1c018),
+	GATE_CLK_POLLED(GCC_AGGRE_USB2_PRIM_AXI_CLK, 0x1c05c, BIT(0), 0x1c05c),
+	GATE_CLK_POLLED(GCC_USB20_SLEEP_CLK, 0x1c020, BIT(0), 0x1c020),
+	GATE_CLK_POLLED(GCC_USB20_MOCK_UTMI_CLK, 0x1c024, BIT(0), 0x1c024),
 	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_AUX_CLK, 0x1b05c, BIT(0), 0x1b05c),
 	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_COM_AUX_CLK, 0x1b060, BIT(0), 0x1b060),
 	GATE_CLK(GCC_USB3_PRIM_PHY_PIPE_CLK, 0x1b064, BIT(0)),
@@ -284,6 +300,7 @@ static const struct qcom_reset_map sa8775p_gcc_resets[] = {
 
 static const struct qcom_power_map sa8775p_gdscs[] = {
 	[UFS_PHY_GDSC] = { .reg = 0x83004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
+	[USB20_PRIM_GDSC] = { .reg = 0x1c004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
 	[USB30_PRIM_GDSC] = { .reg = 0x1B004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
 };
 

---
base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
change-id: 20261116-sa8775p-usb2-clocks-a6a86451e79a

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

