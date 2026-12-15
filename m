Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A04606A680
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lWIwSnu0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CKk/l7j4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NKLEwXQM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC9C460786;
	Tue, 15 Dec 2026 09:48:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ih9Ql9QUeLVF; Tue, 15 Dec 2026 09:48:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B9316078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328088;
	b=XVt4xiqE8gKSyuDWtecGevcWmG5T8SQ8HSmvNPrPzWAvxLQizPLaaHmkmhLYI4bJvDnx
	 P/lig5XsIjgA/DrdS371KB5BJ7dw2Bf9NtfqVH7S5LO5VONJsHr48GHVrsq1GGwdvegkx
	 MXf7WFgzkuSbs+IdOPP2gc/PoskQ9wSaJ2664QGp801OT/46LwdvLH74nO7lB8Q4DudCn
	 F6h9pfBxh6f6Io5WGARluJ3tBh+LkJDvbM2LFIH7PUISBp2E+qQiJgCaddCHHIqvT/h6s
	 UimiSUSTPPOlqh0JUb1QpCnB91wyiWQEmSNun64ZMcf4h3437h0JTJRPReHXwsBgMBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328088;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
	b=YZI89uA35ciThu6yC+QNnkQHRy11VGkr0wdLT1Yb1W0sEpRzOG6fjN6Tpc0iA8F2Uedo
	 Hd/+skk6DcKwoLZ1hx7XwQr3gRGQmk5zFrg41IE3tFLvnbQHoxtW7xoJjdD5obxbLJng/
	 u4njBrrg1E1A+loIgPWcECO+GH9zR1HkRA0Wlrcw19heuMo2bkiL7wW2GuYDUxoErdKL5
	 oIN4aDAnJt/nCr6Ltw2NNPCwG/Eoklpbe+lCiM4aW00hTVzdywalTzFrp/TfTX2E+bWoL
	 5YlIzpVDmkS4xO65TwUonVgV7/qUvDt8Jg+9UFntrUOgtLlUmdrXRHKj6Znb0Y3IQGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328088;
	bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lWIwSnu0bSDeOq9lqfr5NxHjekMkMM8AFsy/WJq6Md+mNuw+tNkrX8t0H9DL+IEwv
	 1h+66FtZ10sdnVGGgfgqkrFvfJNYCeGPwE6+fjLwEyYe/Z/rYDIwj7/1IUeKme4WCG
	 AlbbVHT9bu0ugoSxSPAqE2+wQebzBP+YjHUzVIzxyBG1i9pNeXVGivHqMGLk6c2Csl
	 /GQlGJhWPcQEvnSfXuWnM8KS6nI6eQzi09Vg5zdcyocDO1Ur4idTE+5QeMsafUA5PI
	 KGv56HJ5CRMTiFUz0B/82TWTLqlTEPVWhCnyTFgiWJsul/8+YyAMm5IOrQiD7OOXuz
	 OS3oa3bWEWXzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B9316078F;
	Tue, 15 Dec 2026 09:48:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D6CD1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4266F80C35
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rKl8r74hTXwf for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0AA1E80C33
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
 header.b=CKk/l7j4; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=NKLEwXQM
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0AA1E80C33
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:04 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF9KYgR2932270
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=; b=CKk/l7j4dWRN+TMK
 rBMozGxtWo7q5FBEgjEp13ZriCJBKePDNryByL8fKnKEc/R0/nLmA0YcuDUFDARt
 8J8Ti/fYqnvhOdroEEM50Ys094U2u7+zimbA3OcuWK2mf8sgF9z0q/1YSLbAq4RX
 sH9bsGEFZfnuOdS60mcZ7sZ05Z8GLitnp4IMOz6Wf/AzznAKIvYuF1eomg22/0jo
 c9NiqUGkGN0YacpjmOFQCjYR35vr5GJpdzDa3M4CBRG76KCN+BA8LMDMC/TFX67U
 7y9kLLJvzKsgQhapZMxIvSDkJtaHyjuHu8vGiemaSVpln6501fCbEtnHkPd4DwG+
 3QMVgw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51h9p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:03 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cd65070d3feso342665a12.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328082; x=1797932882;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
 b=NKLEwXQMyf3o3LjamyoCd/wSI3URdBlen9QpEgQD7F/5Dc4sxTBkBhJn1FUKMxB/9O
 +1p/Rvs2kET/WSALe3j8dgJOeBjBl+O4nPM8ryE4DkWlOs5opyzfrssN0BTcTbrRq7Gr
 gYM8q9GvjyHqD5mt91ewgkl++nmqaxZqrGNqkD+U65v+GGTdme2TB0yypX7bcqIlnezh
 czS7WCZR0ctmTseWM0IXHVjXEbmx/nekvM28J+82JW5/vwpr2BaMhL9Vu0bOU2ULfrAH
 7M+jAJCxPG8uzI6xjKzWuWnP6DMERDR8KEUQjVJumNvIV2lO8mv5De6YiHETUUJbWA63
 Xe6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328082; x=1797932882;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hjSQopGw+QoeZPtauGQQAlnrpv4gSl/VFwZTd0QLkR8=;
 b=z+J4WBqfIetHinO6yXsQ9i8s1qKa1s4QeTRh+FpAALiDW81FbaN0awObu6O0oNz9Ez
 djnw3Xl24SKxr2S+e2MeM7eEcAelR5Mq8QDxHc8tdqVrkd3VLbGJFutWy4QkTE024Yxq
 WnlyHemk6C0wDlG3xMDt46iAj2xxMAJGvDLa8iap7e4e3xT1aTLYOO6ub63Ywhwx2/VW
 TJjMyzHUS3jJzXh7WUZFxKRpXdbqwoxJKExlnHPhijtOHNSp2NlzON80cVpBP9z2cKBT
 rsC0uSNva6nG1XTzHR5yM8pfbrfas3xZu99yDMWKsdX9KuX/f6Lyt39+wvGhoh3zFuP5
 lAYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHms3gQsJZRwGr6s8kZgvMZbHXPBC+FvDpxIc6c/Gp36g80+DegLYC+69Ys/HIzaoSI59jU+fQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFVUK74p4Dcu5rm77gERTFeolIk5YOlUd35HHF++pFqWidhDpyJ
 bZ2DlFNdcFDJiovdRF8YypTbC54h79IO3wmj/3Xh8B6JMDRedpbYNbz3LtNlTTzYAywTkLRo/cJ
 J+OOzYL5Z6JSdbu8JG8nmzPBP8/lzb53w/IiyYpB9hx4RNlycdZTupG1/Vn9f9g3sAXf+hvY=
X-Gm-Gg: AZFdTZdTOsZL25JOxiG8VODraykbh0JC1D7mJ853t2KRdI6fBMFK4WkKzCxVoSsGWUM
 o/sOdn36hFsCTrTzhsWv9IfT/ePQSIIPJqQqRm8JSmDCjTC0sXCyXoqIicI42MY7xE8COd5RUB7
 aY/171NHjgyeHr/gKKqCm3XWyOLnayMq2J520jFl3ghxW+hmbhBeXcCHJDSK1Hlo2gb0Mq5kpQC
 DBr/NU8LBFInP8rqNnnG1ixD9E2La5X0Dk+/HZuNJrSut/tJszV9h96PzzcRsUNb90edKO2vj5z
 5rPplSjRJ1npHQBba2iEatdlpwKZ4HcaXgQsIwVbTmtTW2yK28wrAHLma7XXl8gnzkAvTwp2k90
 ygsoY+QJ3EIv7yfWW5AAyFyhRmxgb+UG6CqumnDdOfujp1gL37Kcyf6YDS5upnWx7cb7yMd8Qgo
 r3kyMpbj//MYDovGMuOUufWI9D40MJMLrOUn0scMFz1Xrt6n6EbyAx1tFtDszmgTvCa9wkey9R2
 Zu5kw==
X-Received: by 2002:a17:90b:2e0e:b0:3b8:ade5:7aa8 with SMTP id
 98e67ed59e1d1-3b931cd9babmr1068580a91.18.1797328082441; 
 Tue, 15 Dec 2026 01:48:02 -0800 (PST)
X-Received: by 2002:a17:90b:2e0e:b0:3b8:ade5:7aa8 with SMTP id
 98e67ed59e1d1-3b931cd9babmr1068563a91.18.1797328081920; 
 Tue, 15 Dec 2026 01:48:01 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.47.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:01 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:44 +0530
Subject: [PATCH v5 1/7] fastboot: block: Fix NULL check on blk_get_dev() result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-1-7af8fddc07e4@oss.qualcomm.com>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
In-Reply-To: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=1126;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=6ui2ygHpnpHnSAVLH983P8152ogI95KmgM+IzA/TT7Y=;
 b=+DMBVhUMzHiJeOYVJjOe3SsvyO5Bi04w7AZnq6GZrbD9JOGNHKz1XX/xIoVnL2g7FQBJhkBDX
 IqrRm94Hab0BG39ab6U55Nrvh5IDe8q1VhEvSdsLkaMdu/hNuWZPEsP
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXwl04rtg6sLXU
 fXQx4qpIpjRaevvMy6G/VsB8p/OkYn/6H9nlndE/jkhdvBsdnDMm8Acki1c6Mct+tf4brRer+sU
 5QlYfwyC/frj4Eum5we8Vj/nyZ3e7PpbczuODWOk/GNGtbEDEKykDl85M9xbtdgZhNapCmnU7Wj
 KckhwoPb+jlFm8370EzX4Bgr+LgGrXo2GY9nW1kazrm3pwA9uCvsEIs6ndb/39KlxAMTTPNagZl
 29uvlRDIYMEiJm4FgOhKBoK2cLPCvCcGtlIcuMdaBjJ7zvyWNkKwZiOPkdTZ8Gjt5kBwRk0+xN5
 WwqgaXz3ThTt1PkU+LfqcVUD3dll4+WbsOZyX8HQPrndXYVem1ixJMejwEzWG6jJZTmXEQBKfdi
 FLHmriL7/Kt/WHsP1OnratVzJ4RYbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX7VGzDHXDvp+L
 p6O1i54vBRwJ9jqXWK+UWEymeqIG3z14cNxJnLAvKuRGld8TrO/LNE7FfrCKyEm1QNVGfLL2wC0
 KnCGb8ZybO+fb1QbDeudM7R/Zj/DDIg=
X-Proofpoint-GUID: vcMFZXAjzd29soqAU_VO-wuXCUbdKGzP
X-Proofpoint-ORIG-GUID: vcMFZXAjzd29soqAU_VO-wuXCUbdKGzP
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210cd3 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=3WdiRz65hKaqbfPnIKYA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 bulkscore=0 suspectscore=0
 phishscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150038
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

fastboot_block_get_part_info() stores the result of blk_get_dev() in
*dev_desc but then tests dev_desc, which is the caller's pointer and
never NULL. If the configured device does not exist, the error is
missed and part_get_info_by_name() is called with a NULL descriptor.

Test *dev_desc instead.

Fixes: 4bf92b541af6 ("fastboot: blk: introduce fastboot block flashing support")
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v3:
- New patch, split out of the device selection patch
---
 drivers/fastboot/fb_block.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 68593244ab9..16b94b8a0b2 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -147,7 +147,7 @@ int fastboot_block_get_part_info(const char *part_name,
 	}
 
 	*dev_desc = blk_get_dev(interface, device);
-	if (!dev_desc) {
+	if (!*dev_desc) {
 		fastboot_fail("no such device", response);
 		return -ENODEV;
 	}

-- 
2.34.1

