Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D155606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a740gw7D;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Krm9+34o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJtsJ0Xf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03D0680DD1;
	Tue, 22 Dec 2026 07:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EMkP2dyWwigA; Tue, 22 Dec 2026 07:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5404D80DCB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797924372;
	b=k1miXof/qWO9StGRu4vx88n0z2T65uSZC11cFYlH7NlXh3Od83aSri19QAOI5f9GmnYa
	 IX3/vrFRh9027eBr8TrJJL42Pc9bgppzrfWxp88SihcOqQG6YeEdqtC5Q7Slaxli8K4o6
	 vqLb5/FfZNrCKrgHSaLcC+J1uwzWPqAhhVfvlKUXgrXArNzSkWhjGG0OO3Aa02sGE/6SR
	 9E/WtqBG3wxKkgsOQpESSEZcIkMjq3c18JAssHVbuT+jy9XHqSpGxwoG1pM4ttzWTfy3Z
	 RGBfO9MDrwYssmdeYjVXINwEN87gRXU+1MvwagvRCQrHxC2QzE633Uy/BqhJsdahJqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797924372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+BMnfOJy0xBlQzoxCoA9nzfa778ZPnStP8kyxFoUmiw=;
	b=G2Hl+Krk45iLaX03RUh10G39/wPeV5L5bC7qgeuOLJN/6XmffFi5mqJPCcCjlBMU+uVg
	 zcQjbnqRyyejdX79N+zqeFmQU0Z510X+3/pNTDw7oWahttaqSwCUeBM8ZA2UzMSIC2IQC
	 3qmsWmhQZ8w2m0ON07WufNOgYzwz2H6/Ub1QSp6MdjQ9+KYJzrRCU77OVRSagYUzhw6yI
	 6f+qfFlJ6noDwHx2rTql6rckLV9ntDfpBRhosMmAI4pLHQyHtrw42/fUI9aZn6tS6MkQS
	 yh+b9CqZXtfyE4XeycuEpfWtTFIvG6Jmak7vpR0VFGAjIP5pZ8ZSuc5CaRhQTXdW69Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797924372;
	bh=+BMnfOJy0xBlQzoxCoA9nzfa778ZPnStP8kyxFoUmiw=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a740gw7Dgh2JEZ+HmWbBgZ5d2bGCM6oL1ay8AgHTTXbQN8FXcjDywDbnUSwPILnSh
	 cWXRcOeGZ8Oz4bW34px9h68WlsZzpgJfNCAULQr8Timlazcku69IZSVc26LnBWf9Oq
	 SIUfIKxax+SsFwztfvyJgPE4FoTAOj1pecSJzl5S32uSuuOtYhfxVFBu+y3/ZEPhaW
	 kR0cEvZhZeCnX7ojqjxHt8xUOWqjzrtymGNQAkgLRrMRv85hSFiPKEMZI0w50XBfi6
	 FApWwkiCWDPdUypxj59sfUDX1TFqMAIT2rRjSu39W21EllYxLGC/0MBDuuQSbuFBbM
	 a9eC7yB8PJluA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5404D80DCB;
	Tue, 22 Dec 2026 07:26:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4466B35E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 36FC5605AD
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bFsPgml7yWRc for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:26:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFF6E605AC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Krm9+34o; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RJtsJ0Xf
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFF6E605AC
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:09 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5UtPc105815
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=+BMnfOJy0xB
 lQzoxCoA9nzfa778ZPnStP8kyxFoUmiw=; b=Krm9+34otVYBNngvAybVpjAIwkd
 rYtBsmbNeoAUhWNd8vFclHzpWRWscq85picIW+BhP+e6tI6W70BTCngmb6CMYWDc
 zh8tqgrFzDF8/adQCLc98dKn93rDWPrTgcFkeFlJQx8f55OCssjKG2COAQLcbBYy
 2SejGt098Bal4wbo/aqPRH7bxyQ0WLX/ge6EWc3cH4JOuvk0yGBkjVQYkX0A0uCH
 t4fgOLvh3GJtRv6g0nJJHIwe47lg9mkDpMfRjNv11bPgh3QpB7iDmHX00xY/Z2jo
 TmbgXJZaeNwVyG3xBf2mNLyjLorpmV/StBcMZTV0wDtVkrF4CcWskVoleiw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t8js6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:08 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1c68ac7feddso500122c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797924368; x=1798529168;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+BMnfOJy0xBlQzoxCoA9nzfa778ZPnStP8kyxFoUmiw=;
 b=RJtsJ0XfUwufnbzCr4x2S9OWVqExM2D8fVxOoa1xCv+v2/cycvRVpHppeGUWEEihcl
 k6RNWqNhYHJdKuHOAuY94fpIETa/Qg+3zfNoZyggde0fKewVU7dbu8wJ5gdzG1La9Dr/
 e0y9Fjgs4Vj2Bypqk9rslj/J6dv52A90cn42yfWyANlPK1fvF9333rbGxECG16b9gM+e
 JPmDGJpipridOi05ifsmPxpc5Q/9No+y24JmAW0mCOhEOs03VDBMbOjKyar27FyaIU6d
 cj7PFMJJ7hqgVq5nFhLVNvQrQyQlIFeLR5ODK7Gptr4O/uqcXO4b93vHvnoAHA1bOZ/i
 WihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924368; x=1798529168;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+BMnfOJy0xBlQzoxCoA9nzfa778ZPnStP8kyxFoUmiw=;
 b=hsBIWRHEqjwaBRgdcTgEFkuzY4mTUR1pPMVzmM04ye69bVLULeV3LqRTjYkP8n9rx6
 maPtjElW3D1DhI7HgBdFqHV+qL283yjB+rwLS67rEXHxQl7s1rM8DWs6VWesoof1hHXf
 b+vw3VkLhAqgJfSsQdDdCP0xhQfhmGkcYf/Ziu3PO47YFjpV/vxLTawgd+yBEkUVc+UJ
 gdptTQbuMQkN1HOjbjd4w0uuiTi6OBTmA+Dk0JZxdpTEo084KpEB/XlT71suV/OqA2gd
 3gsNVCqVrKm4w7+rUoqSgzQbUDTE+ztmXCxD1drqZ+JaUcYszI9uDxqAd0trsdCSx58S
 NOQw==
X-Forwarded-Encrypted: i=1;
 AL+hErGiRvEKuRc0x4MjV+s4st2W861/0IpyGYLuEzuxwtkIasVB6g75CXldY2F6myJ1YgSyas3b6/c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFymMcHmLcdnfAQUhx4ZmYuP1gEkxXztqSanbb+LFHabUDDOIG6
 iO0bC53JfxvBhvWfPaKzsOalksIYNWsTABb2UFx+0KNB6xQme+VVG78Z4jbdoONPlIBz2Godth+
 S/pDDI2y1Ia1oqhIpYHLY9GaYb0kVngLRadU2PlKTD8FcapS9BRTJ6mg6IZWQ0rclKijxEfc=
X-Gm-Gg: AZFdTZdbjQmcDpCsbzO8O+0y+sxzfb4jvIwh0wlh9XS9LjoCJhWwmkXO5oslNKoYdsu
 zp2DulEka4ve5bzetln1pEsZ/UHmRpDZgqBeLwsr/0+qd5DqBQwEIfozMAxKo1ZVrKvR7MX01nh
 25HF/L3az3sruohSZiVrW8CBuzYTjqGXtXJ/7y1yY0frsR0aYrioJBfH/k8JcSzeRMYgSCjS2/A
 UVxWYeM8lQBLONhl0CmL2fN+g5kRed4w2CYPpeQ9R2Hy8bfdfMDonOzagkfzFtolXJFGjeT6Q6V
 TilONk7mZIwHJz0b9++2LhgzgXHQK94eiT5YkyKcs1W3d+F3rqqtyGbcVkIR2/zJzGjJCYM1Ru/
 rD67eUn3W0a2w9/8pwfiQ3ou+KM08HIxRKeeUxK3tn/TjmoqAVG2PT8hTYOWbIQ4f2GfOsoXs4L
 incJ9Y3kJwOK8+bdWi0dFbQ94btoAgEjicshOl4IlWTWM0Y3vDSfS5ic5Qrt1W/bnQ8M5EIs2do
 tSIjbY=
X-Received: by 2002:a05:701a:cc88:10b0:1c3:439b:ba1e with SMTP id
 a92af1059eb24-1c9b669b752mr1098426c88.5.1797924367762; 
 Mon, 21 Dec 2026 23:26:07 -0800 (PST)
X-Received: by 2002:a05:701a:cc88:10b0:1c3:439b:ba1e with SMTP id
 a92af1059eb24-1c9b669b752mr1098393c88.5.1797924367187; 
 Mon, 21 Dec 2026 23:26:07 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm29595925c88.12.2026.12.21.23.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 23:26:06 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com, xypron.glpk@gmx.de,
 ilias.apalodimas@linaro.org, balaji.selvanathan@oss.qualcomm.com,
 david@ixit.cz, Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 hehongbo918@gmail.com, kforce@gmail.com, tomaspaukrt@email.cz,
 jbx6244@gmail.com, aswin.murugan@oss.qualcomm.com,
 naveen.osdev@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 2/3] configs: qcom: enable
 CONFIG_MSM_GENI_SERIAL_CABLE_DETECT
Date: Tue, 22 Dec 2026 12:55:42 +0530
Message-Id: <20261222072543.180047-3-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
References: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a2610 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=s3UsFlWg1-saUSqJW8MA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: -6FW-ePx1iX3furOsCONUmFssNmhyaj2
X-Proofpoint-ORIG-GUID: -6FW-ePx1iX3furOsCONUmFssNmhyaj2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX5NrSm6321DHd
 UNtk6TileFR8mDmlaRKtnV73rQKVd1r243LGPxdhBRO4YnSQfCpvdT8uiILxgZ/QByUmK+WRnBn
 QeESHHdJwfTj2SyDXE5KgKPwVWZWUlE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/bKQI5H034iH
 yQ+0N7toR+Fvl9vUFVoGUVUfytY+N8KzUMsdaDCQ3xW4vqRnklI3id1U4N3UTl/6pOzxLOj1HCA
 I5n4+Xr1aLC+qdnVQkyucRY2KOE8Hp47lquQNiiNUPhMyzf5Wt7FABy0/NYnQGkNU3Te5JgYrue
 iBQ6wRRmvfx4Wk63si5UQHbrTwsBUZxJrfMzVbaEA4vApjKg+WUtfDDm0sF371v65MUVWZjUI7X
 odlvkEXRzZ4YXRbfWRbIUAe48TB+dveVSNs4tCdwrJo0WyWspuTxr2EwYLteHcYqW6Ab5ggid+p
 hUOPjOkKuoqygDLOrtz7+VNJHHBcazOpCtFYs6tCPoO2V3OLvMddUceahuZIF52WLycYPPpEyfk
 ldD7Xs+tR0VFHITJ82A/tgtlJY4NjLpHl+8N/yNPuWaVnWDoP9zQMVdD99+Q7HCdzO7VxbKyCLn
 wR1lkAqZ9UjcDQZSCxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017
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

Enable CONFIG_MSM_GENI_SERIAL_CABLE_DETECT in qcom_defconfig
by default.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 configs/qcom_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
index db399d92c44..88856bd8ebc 100644
--- a/configs/qcom_defconfig
+++ b/configs/qcom_defconfig
@@ -130,6 +130,7 @@ CONFIG_RNG_MSM=y
 CONFIG_SCSI=y
 CONFIG_MSM_SERIAL=y
 CONFIG_MSM_GENI_SERIAL=y
+CONFIG_MSM_GENI_SERIAL_CABLE_DETECT=y
 CONFIG_QCOM_COMMAND_DB=y
 CONFIG_QCOM_RPMH=y
 CONFIG_SPMI_MSM=y
-- 
2.34.1

