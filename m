Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AC4606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 10:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zyhGAut8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Opzls7KF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vvy8D9eF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE88B406E5;
	Sun,  6 Dec 2026 10:20:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tDMewHlCBvy1; Sun,  6 Dec 2026 10:20:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D5BAA406CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796552458;
	b=osm2n7jUk+dTZxdkOmP8ScGY5eirM8rxrDurG5dBpdWlpodrDVZmMpakPv21NfgjkQwt
	 s8kVAcvg6p/dZmqDRdZ/TO1g4oq3RDjm+1BzFzKQDN2s0jD/SZEqiDbrzz2PR2wwHh1lp
	 mCO+WF+KG1yPX+v6SG7a/Jf3CRq1o+qa2PMONGmWdvvmEiRcSialxjnPoASziZJ9We/Wu
	 s6+Lhlj5Hx8AbAOZ/7U67F/AzaQz7c81d2PWgkECw4QA8IY1F5rlY26ff679w+XkqqukN
	 esK751Tpj5+5SyZr92g1048mEcQKYf2mAgA00ach8fxsmhrznz7DqEp2EBzWEa8iXrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796552458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uGgVothocbUgJhLdsxQ/Thc31yUPrE2/RzIQMbRUht0=;
	b=lSCkf+VqIBW83gW93329nwPCAOvLCv890YND9dioW9/Fl1K6AMsj1Sfeocf2JNuQSM3K
	 INUDP2AHOasgJzdnuLfNRcyrQg+RzD/WJDxaIIRGa6XQve+jq21schBhqd11kkvt+/RcX
	 nHI2WPCQJqOMwrRqUii+zpNi/2W/eOAcaiY8JQXDh6thrcjotipzhOTJlYVjTgO2QSPtL
	 Z82cerDbSbAOzdJz9rUQk/s5MPCbq9ok3kTU9dtcmdXrnZG+V5Z+nFfN/+UlnCt6EiCRj
	 5jKee3yUo/REN/6QfBwkoVIq946IlzavcjW2AJcOpaHKLGgwwsgMNmR5dDfBEInE5Rg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796552458;
	bh=uGgVothocbUgJhLdsxQ/Thc31yUPrE2/RzIQMbRUht0=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zyhGAut8eNiyOce+FdYS7dDSar4dhfwsR2X8vQx+Va4X90n/3/sVTN5yOzkFl8r+B
	 g6mSf1EzHtB7ImHSzP8YLi86W/SP60EpRKPHyTw0oxzJWxmOkkicvr3/majo1aHcPf
	 bXglFc+nqzZ+vx4aWd5mxD7/yWorpKJbILxKxVzsY5wTdqV3qWSVUkRNh2oiOMr6Bt
	 tnKL/jbp7Zxi4HdnzWWJZxD1gzC3zEmbLC+65y5wD8tcNr16YgRHQiiQ7vaEW0S0Lz
	 1tdNjnHWwoqy/JtuYqjfCgth4zF6lNLuoRQE344FJN4ZLIg+wbPF0QQamco81LylC4
	 GERNvJCILQznw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5BAA406CB;
	Sun,  6 Dec 2026 10:20:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E962C76B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 10:20:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DB3DA810AA
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 10:20:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u4xMpyHOZlHV for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 10:20:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77F7F810A3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Opzls7KF; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Vvy8D9eF
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77F7F810A3
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 10:20:54 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AKs79251692
 for <u-boot@lists.u-boot-project.org>; Sun, 6 Dec 2026 10:20:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=uGgVothocbUgJhLdsxQ/Th
 c31yUPrE2/RzIQMbRUht0=; b=Opzls7KFs4fDr3S1KrHaMlLQOYKtQU5WiPyAXJ
 jooayKpF+LDQNRImdUQCBS6n4BrMxu6LLpNpyJj6gTGkEaviuSOYDCdBvFbqKJ9x
 DpF8oWsbXFtlnV1oh8qs/Ui9IEFUOT+ApJ2zhZXxQdgIVWr4rR7u0q6TRTAMQBRJ
 QGiUGmtC7dii5AN5hIObt26oqmpw7Je/W9fQNOvFgUAPMt2ykwJUXde0TlsEkp/O
 T4UbC80Ri08gHGfcIstyAkhhPNpUw2mJytsFRxR/5Yx8C350GqKHz8OY3N0Vvb0b
 Nia0mFX7B466eEPz66p2LGltTbq7FYysDPYx63Ao/XQ7J6Iw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk539tg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 10:20:54 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5fa8e99so7808183c88.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 02:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796552453; x=1797157253;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uGgVothocbUgJhLdsxQ/Thc31yUPrE2/RzIQMbRUht0=;
 b=Vvy8D9eFZWlb84aBO3/4kYm8Zfva6WL1dVdinC4tC4dUEWT7TNnOetjgoIZbMHgjNB
 FxVv/tZZALRrD/0fSmASrnZqqN/wab6TDdzAPOnCLevo8Vl1BGySUHR8HG+yItzWhfZY
 0LS0Zbgrn15db5cXFt2elcMULBxZ4T2SRxcckX2WreVJQeY+738dW8C7knGbr2A4yq4C
 nytEOHcdl+y1lnu55grvVkyPNlBGokVKq6qPOpQxStqVu8W4Y4GXnxpIa0ka4K0o+wTg
 tlHsnNJ2pCsR6CgxYRCu2dcfUWrBkgfgq0Bc/05v/YbHkWQvflOHKdnY0OiAR1kTtC7a
 /QjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796552453; x=1797157253;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uGgVothocbUgJhLdsxQ/Thc31yUPrE2/RzIQMbRUht0=;
 b=R5i5rqVVV+cZUP7v3e0ow/wSA+hbLbTbQIn1R39g0iMWprT1CjZxfgDQe81h6+nZZ6
 Mb8o/VVTw3tUmkg9k+oxYIppXULEucfz+pdCULXfJEGWHUu7Iqi4twr163aYE+WXqE1R
 yVVgSdro8gkOYcREI9rBRtWA19nI6NxMChgAkBpGz/34CrXwHzLeVK/EefPPdcc4TXcu
 gwZXYcSYrqujAMaj7erw3n3MPs6axJWPNy+LOTY6ZyJJTfHEIwoLqn54Cp0X5YW/vzmS
 UyvHifd2XKWI9sU37G9b1LR5u0a+n7ycEXpEYSkicGwPlW+0UXFPDM7tnkMWoJP/bDS7
 8ICg==
X-Forwarded-Encrypted: i=1;
 AL+hErGCy8+1GzUcBOujlO2+xolrvPLJAMrmIAsZjSlbDtZ8ny4F1NFZ+cSUQMlKIbVGizxFYhpNEi8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/KKqx9UhX8kIVK5mKDDRhfXxLglhNQCjVI5frCmR4hbJTr8ZBM
 HPVXQyMcGJIlenin5Iyu+TtOmQdFxuFv2FRbkQr0seWFD3yssfBg/mcFPMPF84jjw0s57MJ38WE
 mwGhH56kJJQYh27zYRm+l2Iiijqag9ZK8XRBr97zpZTOKA0H0qeyCYz6y+VIvuz5ltUv7QII=
X-Gm-Gg: AZFdTZeFpq3qegHK9tukP9MWIRdSAHru0xWLl7kVzl6P3ZFDscOXvI5HOfOKCy5VjQT
 1SCKjQUgMKrayxM+gbTJPG5rZwbR1EiD+AWxmE7FyxFQBZwFsUdH3vDnRCfTjPzo5DE19uOsSlh
 qNS9wZ+VNDT6FHvoR1bNd38I775SogaIVtoBQMFSrJlIY9+5lHqxN9G8EbGWMqO41woN5aT0fi3
 KttSydnoupJIOhiQP8PKWBkCuLcYS/fYwPcjrfbwnpQDcSMA++FMzsvmE1rEGgMMwnE5ZBG9NyO
 TUaEXBMpL6mcDjcKLW/BE/w5jx28swKhRFsr5QSrlKtfxzF/vWfxZm/8JLsVrd5yxy0SBWaBFp5
 Yf9NwnXh497yqLX7evXGO4YaVzTpPshNrXapR2yLUAtfxClUXV1fXGVTpkIN+JN5U53NrfcbX8B
 0n1fy1CfmAvcI6Q+163TJtp5UyD22UqqZOYHInM4eimfwJ+NFDq+1SmWQQ8IQsf6DerlOrBE8lF
 mP11w==
X-Received: by 2002:a05:7022:b191:20b0:1b3:b8a2:825d with SMTP id
 a92af1059eb24-1b5d705bd90mr7616870c88.3.1796552453066; 
 Sun, 06 Dec 2026 02:20:53 -0800 (PST)
X-Received: by 2002:a05:7022:b191:20b0:1b3:b8a2:825d with SMTP id
 a92af1059eb24-1b5d705bd90mr7616850c88.3.1796552452489; 
 Sun, 06 Dec 2026 02:20:52 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d644109esm27986186c88.8.2026.12.06.02.20.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:20:52 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 15:50:31 +0530
Subject: [PATCH] iommu: qcom-hyp-smmu: program the SMR mask from the iommus
 property
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-iommu-qcom-hyp-smmu-smr-mask-v1-1-c1f74ea545e4@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAO42FWsC/x3MwQrCMAwA0F8ZORtoCxbrr4iHbc3WIFlngzIp/
 Xerx3d5FZQKk8J1qFDozcp567CnAeY0bishx25wxnnrjEfOIi98zlkwfXbUn1QKyqgPDHEKROZ
 8sdZAL/ZCCx///nZv7QvL/B13bgAAAA==
X-Change-ID: 20261206-iommu-qcom-hyp-smmu-smr-mask-9db9ee058110
To: Sumit Garg <sumit.garg@kernel.org>,
 Casey Connolly <casey.connolly@linaro.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796552449; l=6467;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=oi8cVeA3HDYABeR4qlDqks8odAOqetyweFXJtYGuyMY=;
 b=ZO3DOX0DkgpxqQHkMtZ3g4e5rn+h6CjjfBAcHTdgJ/6YDDxWw86LIa8kqb5ul4pvXnG1AIemP
 nJ6MouuX8CzBGYzrC0VDkNxLgHwvj5GQ67y6CicV/lFUFkcpxAljxzD
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX/nKB51C6fkq/
 yJovVhO8MuOTwSFnQvIieOAEkwvOPtpRpygpgVn2NR7ai6fn92hSGxyEalXj53qnyXkXm2k8QNa
 2ryuw3EjH4slJi4Bn/Wk9obyaKqaH08=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b153706 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Ke41s_bMs7v_yWbZTPEA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: Z-pZHFbYP8Ht0FcxyMjAHUdlJ__D5tqw
X-Proofpoint-ORIG-GUID: Z-pZHFbYP8Ht0FcxyMjAHUdlJ__D5tqw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX1qVX63zEFuMw
 jSWYtzADuvP5Y8d6idnSojGwZqR/0ECZ13HznD49okXT0uYz47O7cvpdOAwgp1Uah6QtycnpYNf
 EU3syg6NvboLt9ENFx0VVnGBZwmvgSCcgYqoSs6txlpDClahQEhemhaJ9O1kW/asZR6R2IqAlL2
 FO5pl6fy5KihcbKH85riFBFdV5c4oeMxPzphoS+wzrLiIOn+H2KSxZwVQseRSVvImjN4Q8N/Nym
 INiDv9sRDdCQpm+7luu4I6trFqv2oZcUsHuP+owbFukXg8s3VHNly01ZMYp1kwg0vmwtBeV+2+c
 p75ZA0MY/LY0zAUD3i3lvAtOr875snFdTODXIIXwcOoJR/GNbMR7FwfpKLcFscq/ETzUoCu8mnK
 OKkebF0q0Tw41DN9PEda/pmIqOr5LVpYUTbmZWf48NflmiOcUWB3AwZEdtoCkg+Se84HC3l28oV
 H6NhVMkJOX7CrLoW0gw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034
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

The driver reads only the first cell of the "iommus" specifier and always
writes SMRs with a zero mask. A device described as <&apps_smmu 0x120 0xf>
gets an SMR matching SID 0x120 only, instead of 0x120-0x12f.

The SMRs stay valid when U-Boot hands over to the OS, which then finds an
entry that partly overlaps the one it wants for the device.

Read the optional second cell and write it into the SMR. Make find_smr()
compare ranges: reuse an entry that covers the whole requested range, and
skip the device with a message if an entry covers only part of it, since
a second SMR would conflict. The mask is limited to 15 bits because bit
31 of the SMR is VALID.

Fixes: d3db45cb9c0d ("iommu: add qcom-hyp-smmu")
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
 drivers/iommu/qcom-hyp-smmu.c | 73 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 59 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/qcom-hyp-smmu.c b/drivers/iommu/qcom-hyp-smmu.c
index 5b37c21f66c..67256397875 100644
--- a/drivers/iommu/qcom-hyp-smmu.c
+++ b/drivers/iommu/qcom-hyp-smmu.c
@@ -62,7 +62,7 @@ enum arm_smmu_cbar_type {
 
 #define ARM_SMMU_GR0_SMR(n) (0x800 + ((n) << 2))
 #define ARM_SMMU_SMR_VALID BIT(31)
-#define ARM_SMMU_SMR_MASK GENMASK(31, 16) // Always 0 for now??
+#define ARM_SMMU_SMR_MASK GENMASK(30, 16)
 #define ARM_SMMU_SMR_ID GENMASK(15, 0)
 
 #define ARM_SMMU_GR0_S2CR(n) (0xc00 + ((n) << 2))
@@ -106,6 +106,7 @@ struct mmu_dev {
 	struct list_head li;
 	struct udevice *dev;
 	u16 sid;
+	u16 mask;
 	u16 cbx;
 	u16 smr;
 };
@@ -130,30 +131,48 @@ struct mmu_dev {
 #define gr1_setbits(priv, offset, value) \
 	gr1_writel(priv, offset, gr1_readl(priv, offset) | (value))
 
-static int get_stream_id(struct udevice *dev)
+/*
+ * Return the stream ID of @dev and store the SMR mask in @mask. The mask is
+ * the optional second cell of the "iommus" specifier and selects which SID
+ * bits the stream match ignores, so one SMR covers several stream IDs.
+ */
+static int get_stream_id(struct udevice *dev, u16 *mask)
 {
 	ofnode node = dev_ofnode(dev);
 	struct ofnode_phandle_args args;
 	int count = ofnode_parse_phandle_with_args(node, "iommus",
 						   "#iommu-cells", 0, 0, &args);
 
+	*mask = 0;
+
 	if (count < 0) {
 		printf("Error: %s: iommus property not found or wrong number of cells\n",
 		       __func__);
 		return -EINVAL;
 	}
 
-	return args.args[0]; // Some mask from bit 16 onward?
+	if (args.args_count > 1) {
+		if (args.args[1] > FIELD_MAX(ARM_SMMU_SMR_MASK)) {
+			printf("Error: %s: invalid SMR mask %#x for %s\n",
+			       __func__, args.args[1], dev->name);
+			return -EINVAL;
+		}
+		*mask = args.args[1];
+	}
+
+	return args.args[0];
 }
 
 static struct mmu_dev *alloc_dev(struct udevice *dev)
 {
 	struct qcom_smmu_priv *priv = dev_get_priv(dev->iommu);
 	struct mmu_dev *mmu_dev;
+	u16 mask;
 	int sid;
 
-	sid = get_stream_id(dev);
-	debug("%s %s has SID %#x\n", dev->iommu->name, dev->name, sid);
+	sid = get_stream_id(dev, &mask);
+	debug("%s %s has SID %#x mask %#x\n", dev->iommu->name, dev->name,
+	      sid, mask);
 	if (sid < 0 || sid > 0xffff) {
 		printf("\tSMMU: Invalid stream ID for %s\n", dev->name);
 		return ERR_PTR(-EINVAL);
@@ -161,7 +180,7 @@ static struct mmu_dev *alloc_dev(struct udevice *dev)
 
 	/* We only support a single SID per device for now */
 	list_for_each_entry(mmu_dev, &priv->devices, li) {
-		if (mmu_dev->sid == sid)
+		if (mmu_dev->sid == sid && mmu_dev->mask == mask)
 			return ERR_PTR(-EEXIST);
 	}
 
@@ -171,6 +190,7 @@ static struct mmu_dev *alloc_dev(struct udevice *dev)
 
 	mmu_dev->dev = dev;
 	mmu_dev->sid = sid;
+	mmu_dev->mask = mask;
 
 	list_add_tail(&mmu_dev->li, &priv->devices);
 
@@ -212,21 +232,34 @@ static int alloc_cb(struct qcom_smmu_priv *priv)
 	return -1;
 }
 
-/* Search for a context bank that is already configured for this stream
- * returns the context bank index or -ENOENT
+/*
+ * Search for a valid SMR that already matches the stream ID range described
+ * by @stream_id and @mask.
+ *
+ * Returns the SMR index if an existing entry matches the whole range, -EBUSY
+ * if an existing entry matches only part of it (adding another SMR would
+ * create a stream match conflict), or -ENOENT if no entry matches.
  */
-static int find_smr(struct qcom_smmu_priv *priv, u16 stream_id)
+static int find_smr(struct qcom_smmu_priv *priv, u16 stream_id, u16 mask)
 {
+	u16 smr_id, smr_mask;
 	u32 val;
 	int i;
 
 	for (i = 0; i < priv->num_smr; i++) {
 		val = gr0_readl(priv, ARM_SMMU_GR0_SMR(i));
-		if (!(val & ARM_SMMU_SMR_VALID) ||
-		    FIELD_GET(ARM_SMMU_SMR_ID, val) != stream_id)
+		if (!(val & ARM_SMMU_SMR_VALID))
 			continue;
 
-		return i;
+		smr_id = FIELD_GET(ARM_SMMU_SMR_ID, val);
+		smr_mask = FIELD_GET(ARM_SMMU_SMR_MASK, val);
+
+		if ((mask & smr_mask) == mask &&
+		    !((stream_id ^ smr_id) & ~smr_mask))
+			return i;
+
+		if (!((stream_id ^ smr_id) & ~(smr_mask | mask)))
+			return -EBUSY;
 	}
 
 	return -ENOENT;
@@ -243,7 +276,14 @@ static int configure_smr_s2cr(struct qcom_smmu_priv *priv, struct mmu_dev *mdev)
 		if (val & ARM_SMMU_SMR_VALID)
 			continue;
 
-		val = mdev->sid | ARM_SMMU_SMR_VALID;
+		/*
+		 * Program the mask from the DT as well, so the entry handed
+		 * over to the OS is the same one its SMMU driver will request
+		 * for this device and can be reused rather than conflicting.
+		 */
+		val = FIELD_PREP(ARM_SMMU_SMR_ID, mdev->sid) |
+		      FIELD_PREP(ARM_SMMU_SMR_MASK, mdev->mask) |
+		      ARM_SMMU_SMR_VALID;
 		gr0_writel(priv, ARM_SMMU_GR0_SMR(i), val);
 
 		/*
@@ -292,10 +332,15 @@ static int qcom_smmu_connect(struct udevice *dev)
 		return 0;
 	}
 
-	if (find_smr(priv, mdev->sid) >= 0) {
+	ret = find_smr(priv, mdev->sid, mdev->mask);
+	if (ret >= 0) {
 		debug("Found existing context bank for %s, skipping init\n",
 		      dev->name);
 		return 0;
+	} else if (ret == -EBUSY) {
+		printf("SMMU: SID %#x mask %#x of %s overlaps an existing stream mapping, skipping\n",
+		       mdev->sid, mdev->mask, dev->name);
+		return 0;
 	}
 
 	ret = alloc_cb(priv);

---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20261206-iommu-qcom-hyp-smmu-smr-mask-9db9ee058110

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

