Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1B6606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FJ8qCInL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J6IUNh9h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWxa0xh8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32D2B40BA3;
	Wed, 16 Dec 2026 12:18:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XadpD8aEdNs1; Wed, 16 Dec 2026 12:18:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3EE2840AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423492;
	b=jBfDT6vfFVmCNiLfm6JqtxjEy7Wt7iI5iD5k5F1DPuxCqgRP8JgE7NfF/qgEOKU4H6GS
	 koXka2AMjnx2HFg99QhmuZnZxpz66mirKLIfi6JlentMsH41y4Y6NAAqctm017n1fgSta
	 K23i5kD0SOsF8Y9h+oN6EgREzD6oj+NfNQ02S2ZUmh4QXMYMqHuYLGE5g/71wHbvvrlFl
	 l1hHcdN6T0SoRGH8e7XHiAOW7D3x3g0g5gkP7GPadR3bdLGwzW/PJhJwQGsqTD1xKTmfU
	 Dt53T+eeDVTplYK0gyE3wh71DkpX2GxFK5Yg0D/A6yxKvvnugvhQhfB98OpbkXHebrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423492;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
	b=ccAMX1nRHTm7hMOhMGN/FSYI0l6fz/o4hwlZChxv1kZFJpFjot07JDrtPFZBadAulX0r
	 DnJD146H2hev4s+vwooAoUIF/YHkVWFp0/8L9n/dNx+8wWiohPanLjbkmFg5FAevGIBRi
	 Sf3l7EDCPPyEzqvJY6n9wnvSiMLLoHfdPiEe4QTxsqHHsHXxH/XpbDtomNPoC0zf0bocJ
	 Y3N4+ZVm4AlFxD8Y8gBeKZ3luOZtH48Ob9RLRqpMsHDHz//pgAvhZ1XLc8qLlHZSrFg8/
	 Eh5gYOtcudAxjIPqt0XMtlA3tHBP4pX2dAbhE9fAmKqMfcRQbVDZpLECJhAUG+B7yOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423492;
	bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJ8qCInLJrgVlsuYCNRfmi4hIOwaHaxFROErpDeUK1kYjZ7yXZ0Spg+DJ8pu7DoMO
	 eiyRW5kcbNI81mMKu4L5ea2xw6wV4VBwGWnqUW17CX6C6pJKBxmRYhEoDHtMqP7OAh
	 mOcfs95goJ/aRPVG4bi3qeyi/nrFYsSJoLr3OKan4jE4XUPkbCYutvIuS/XCSKGDwD
	 cGse4WFixSTRtAWOYOR+yv0GkfGDZ3SrDSuY5L6+TAiuj+x0Kyc6vUr7AlKYvYPoHI
	 DT0RPV1UEDyf0y7bIvlGQmh6TtwuBroRwGxFhVTCzqyOq6JIUPWO06aq4QMUhIMFPI
	 VHNAblkQfz3Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EE2840AEB;
	Wed, 16 Dec 2026 12:18:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DEF0372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 13DEC40680
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FGqNcQ-JR-xw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2E8AF401CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=J6IUNh9h; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=LWxa0xh8
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2E8AF401CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:09 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbFA93909892
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=; b=J6IUNh9hwPtBmeka
 5yCrgdN8aJGIXC0+Pz9qay9kURfvksxLtw6isVcAWxDsjFyNFCB1IK5f0eKF471t
 kVfMZAaoV6HuJ2z2z8KE6p3aT3+SnoBDmPGNCpDc3Si40i3ZC7+Cm/OwXtMtyR0h
 l+cmt0dL6EvOJdOpWeU/7HjAStDZPLr7RXjJ1w6ZAeb9F59Qq9oZIh/RyfEVXrhx
 /ONlXJJmNpSlh1vTohOLXwUMo6ggAtSvGBkJE7YzVYC7EUqll0YlHbYPgo7hRKQ3
 +PV3fgMzMU5iN5YioLZwZX//vkGvSh5PkDM3azeqmo0JtGdS8WD8L2Fr+9ZMnuUA
 23dDkw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2n7b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4232374d6so2437839a91.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423488; x=1798028288;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
 b=LWxa0xh8LAr/2UJBLazILRSKyWzPgivbgYnQdKYtU1EbAoowGtZMWLuhyE3DHAVyeG
 aqZlULlJyrRVl5AxLP9JHy+RGG7wxY0TLsdWF1yWMRMII2jPNPHUBv7nOjlMAhQfnfUf
 WoylVy5ZF/Cw+tKLPB2LPlPI6xOt12cINsA6gAkFcuUfphXi9VCpEQfkpkNvk1pBdAAf
 rTOQ6tuTTJJmtHhtmMegm5M3abOTQBj2i5hgPVZXSitkeAmUXdsWE4GdjTlZ/YL1ieEY
 JkgzvQXue0nOcinsgGvPYSKnydnOopeUqhe3OyGcd/7oI+CpAOJtOxNeafza4lpJL3oO
 9FOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423488; x=1798028288;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
 b=U5bguEaU85g7vHFPmYI3m1WMhHDvQAd6iLY1P/GsWQ1K7YHluqQVUJHEGcyUwdV13O
 gsEGf84WpTMiT3a4iQc6urB4BVmccufrFYOzD17GilxaInyhv3GFLTr1w4l3XS5Dm70P
 HxYP9fTFdFr7OJgqvygTvJLmJ36WgkIVXGEPSJ6ivNartOcErYMSfl+TSnI2kd/BbJNT
 KNcrxm5BKmZ8BWMK4hwqf/bU3EXRAtdllD8ysaHz/6QwRVY6iwVkbV9ej1gfqcQ9dpeu
 5/sYCKbDpDMf0Cgf6gkMDrn32vUGhZ9Eudpd0eNjoaijUYPx1FuKfmQqr4D8s23Ilb1A
 1I2g==
X-Forwarded-Encrypted: i=1;
 AL+hErEeuOY4LOACLO+ModilXfsCVNQlrLjBvmThDP6bRdhrpQTwtVtO8rzkBnJT8ZFKup/b7LTk5dw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFPxFHRUzEipA4biepPsemal8oakhBY63p7p/unlVcjlEsvgNny
 4VsxCvnsjO7mKG+KZqiZ1BZzQaZIBrcEJFtVQddeIutm74kOUpEzbhCEiimheGU/d5ky94JQoJz
 99kX6mmOZcLsM1bEaV8Rptyv6T5gD0ncPujQK6sWBaRkY5Zt/DqwvbykY9r4ndFdKM4RA/AQ=
X-Gm-Gg: AZFdTZd1Ym/l4WRRi5xpeJp9ZC9OgDZHUM3znRTw/dk0PVccYPNGbzpfkAAl+QMzaAy
 SWIbbrfZ+pVEbjF9ZeRirHLYBqI3m7L5Jr6KKX8ARir0xNKBeEoF6M2bZU8mto+sgbUVQCu52HZ
 2GzrhNfkFHT9bUU89+mlCljfnfjGl//S+ut2nRcv5KyUjRldNmy0iMNifFkDasc6e3ByTulrDq/
 hTHhIS43bMlwtEauACMXgR+a4AYzvqFi7qxZuyr9ihPtJ+V8tZWDuEJumIr4umlKx1j3VWhvtey
 8qUzOVeQkFiBhYLNahLRg8FSPjgyLcOzxiLgN59HDL7mBJI3LrWlDKD0P/BOd768ZFAwRhS7Yyw
 WGOZ40YRjQy9wYl4S2wrd3g59RjX7ZFsOQo8Y4tNRNbynZygmSRYKsXFZNrGce8o4iIXgN232nS
 I+XttE653gugUvRo2aQ6OYgxdKXLlIzscsMjXzX20WE4SUMMZ7H3mpJWfnmacThSRsgN52LIc9F
 SeA9R6Iqi4enaQ=
X-Received: by 2002:a17:90b:4c87:b0:3b0:97b8:d6b7 with SMTP id
 98e67ed59e1d1-3b946072ef2mr2380731a91.42.1797423488405; 
 Wed, 16 Dec 2026 04:18:08 -0800 (PST)
X-Received: by 2002:a17:90b:4c87:b0:3b0:97b8:d6b7 with SMTP id
 98e67ed59e1d1-3b946072ef2mr2380688a91.42.1797423487827; 
 Wed, 16 Dec 2026 04:18:07 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.18.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:07 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:49 +0530
Subject: [PATCH v6 2/7] fastboot: block: Add device selection syntax
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-2-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
In-Reply-To: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=6556;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=HBQN7kUjQwnUNGRtn5GJYk1MbX6FL84Bm5W5BpsMEzQ=;
 b=XykCjMK+0BHAGz8FCEUBOSj6TFkqFvQ8vIu6g8qfIz//txVao9oblY/woqRKIJMNQ06f5oX3c
 RB7bUnU6HtSDqKisjLi2zHxah4N+rEcLxrS2zZpVr8CWhYwXaQIoHCw
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: E34W-AbR-R1M4RQ_UoeFj0Z_z8AgyaWc
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228181 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=wEKf5oA8-83sUfceuG0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: E34W-AbR-R1M4RQ_UoeFj0Z_z8AgyaWc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX3NBBov7sMlX3
 1rIpxoi8QpHuGvj4LMJnzZlodGvGu66+c1RNmLJJMJ9Fk06t9hj3vYc2uFXNJ08cKQLkUct+V8G
 ZJCpchJZZsy0HxrfBmB480lDtpMZKT0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXyn0+8kLEq+aZ
 JW7MSK5uciRu+4ZF2GMNePEOuggVkJt9gUTCo4mYXYHzw2BV23XIx0Oen7TjXZDUP4bDmizkLsm
 UgbgU2e3rcW2weytEu28gUm61kwig1VPUpf7LYiiV0Q84UvgawKGlCu1hG4ACe9a+r2zXP6PBXy
 4YYbWz4om5H+ae390BJxAIy0MLN10gRMPQCg58QAin9ZjqENKEz3v+Sf1KlYZ1fBDO1WmLEa9w7
 8oYX8HizYzrerotzdmqCZT4C7J/gW3WEJI/DVtiWIPPMF2iqBRjKcYjs/moUZ562MVXtRN4cGGB
 8PJV0MYyWSVtKT764tAWQH14o7iDCGUw283cxch88vcTgvjwYbuZEn7O9Wi4rmgM13rvg42song
 /XqNdon4Kvf76YHWBfIEf1e+SbjPrnOz6P+6pyjH/eh5k8a+sVk1oFlyekmAkuS+nrQaJEEft8c
 vNYVuhb8FgFM4pwPtgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048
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

The block backend can only look up partitions by name on the device
set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
than one device on the configured interface cannot flash or erase
partitions on the others.

Do the same as the MMC backend: look up the name on the default
device first, and if that fails, hand it to
part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
to select a partition by name and "<dev>:<partnum>" to select it by
number, the same syntax used elsewhere in the disk layer. As in the
MMC backend, allow_whole_dev is set, so "<dev>:0" selects the whole
device. Since fastboot_block_get_part_info() is shared by flash, erase
and getvar, all of them accept the new forms.

part_get_info_by_dev_and_name_or_num() prints "** Bad device
specification ... **" for any name that is not a device spec, which
includes every name not found on the default device, such as the
"<name>_a" probed by "getvar has-slot". Add fastboot_is_dev_spec() to
fb_common.c and only parse a name as a device spec if it contains '#'
or ':' or starts with a digit. A device number with a hex letter then
needs the ':' or '#' form, as in "a:1".

Example usage:
  fastboot flash 1#boot boot.img  # partition "boot" on device 1
  fastboot erase 1:3              # partition 3 on device 1
  fastboot erase 1.1:0            # all of hardware partition 1 of device 1
  fastboot flash boot boot.img    # partition "boot" on the default device

Co-developed-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: David Lechner <dlechner@baylibre.com>
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Drop the switch back to hardware partition 0, as blk_get_dev()
  already selects it
- Only parse a name as a device spec if fastboot_is_dev_spec() allows
  it, so plain names no longer print "Bad device specification"

Changes in v4:
- Switch the default device back to hardware partition 0 before the
  lookup
- Document that "<dev>:0" selects the whole device

Changes in v3:
- Use '#' for name lookup to match the disk layer, instead of ':'
- Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
  as fb_mmc.c does
- Move the NULL check fix to a separate patch
- Mention erase and getvar in the commit message

Changes in v2:
- Newly created in v2
- Has only device selection syntax related changes
---
 drivers/fastboot/fb_block.c  | 17 +++++++++++++----
 drivers/fastboot/fb_common.c |  8 ++++++++
 include/fastboot-internal.h  | 18 ++++++++++++++++++
 include/fb_block.h           |  6 ++++++
 4 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 16b94b8a0b2..79a5e2e4ec3 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -146,13 +146,22 @@ int fastboot_block_get_part_info(const char *part_name,
 		return -EINVAL;
 	}
 
+	/* First try a partition name on the default device */
 	*dev_desc = blk_get_dev(interface, device);
-	if (!*dev_desc) {
-		fastboot_fail("no such device", response);
-		return -ENODEV;
+	if (*dev_desc) {
+		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
+		if (ret >= 0)
+			return ret;
 	}
 
-	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
+	if (!fastboot_is_dev_spec(part_name)) {
+		fastboot_fail("failed to get partition info", response);
+		return -ENOENT;
+	}
+
+	/* Then try <dev>#<partname> or <dev>:<partnum> */
+	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
+						   dev_desc, part_info, true);
 	if (ret < 0)
 		fastboot_fail("failed to get partition info", response);
 
diff --git a/drivers/fastboot/fb_common.c b/drivers/fastboot/fb_common.c
index 9184bc6346d..24a58646ad1 100644
--- a/drivers/fastboot/fb_common.c
+++ b/drivers/fastboot/fb_common.c
@@ -15,8 +15,11 @@
 #include <cpu_func.h>
 #include <env.h>
 #include <fastboot.h>
+#include <fastboot-internal.h>
 #include <net.h>
 #include <vsprintf.h>
+#include <linux/ctype.h>
+#include <linux/string.h>
 
 /**
  * fastboot_buf_addr - base address of the fastboot download buffer
@@ -80,6 +83,11 @@ void fastboot_okay(const char *reason, char *response)
 		fastboot_response("OKAY", response, NULL);
 }
 
+bool fastboot_is_dev_spec(const char *name)
+{
+	return isdigit(name[0]) || strpbrk(name, "#:");
+}
+
 /**
  * fastboot_set_reboot_flag() - Set flag to indicate reboot-bootloader
  *
diff --git a/include/fastboot-internal.h b/include/fastboot-internal.h
index 610d4f91414..475dfe482e5 100644
--- a/include/fastboot-internal.h
+++ b/include/fastboot-internal.h
@@ -3,6 +3,8 @@
 #ifndef _FASTBOOT_INTERNAL_H_
 #define _FASTBOOT_INTERNAL_H_
 
+#include <linux/types.h>
+
 /**
  * fastboot_buf_addr - base address of the fastboot download buffer
  */
@@ -40,4 +42,20 @@ void fastboot_getvar_all(char *response);
  */
 void fastboot_getvar(char *cmd_parameter, char *response);
 
+/**
+ * fastboot_is_dev_spec() - Check whether a name can be a device spec
+ *
+ * A flash backend may accept a device and partition in place of a
+ * partition name, as "<dev>#<partname>" or "<dev>[.<hwpart>][:<part>]".
+ * Only a name containing '#' or ':' or starting with a decimal digit is
+ * parsed as one. A device number with a hex letter needs the ':' or '#'
+ * form, as in "a:1" or "a#boot". This way a plain name that is not a
+ * partition, such as one probed by "getvar has-slot", fails without
+ * printing a device spec error.
+ *
+ * @name: Name sent by the host
+ * Return: true if @name may be a device spec
+ */
+bool fastboot_is_dev_spec(const char *name);
+
 #endif
diff --git a/include/fb_block.h b/include/fb_block.h
index 189c708e2f0..3b1abf647a9 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -12,6 +12,12 @@ struct disk_partition;
 /**
  * fastboot_block_get_part_info() - Lookup block partition by name
  *
+ * The partition is first looked up by name on the default device. If that
+ * fails and fastboot_is_dev_spec() allows it, @part_name is parsed as
+ * "<dev>#<partname>" or "<dev>:<partnum>", as done by
+ * part_get_info_by_dev_and_name_or_num(). "<dev>:0" selects the whole
+ * device.
+ *
  * @part_name: Named partition to lookup
  * @dev_desc: Pointer to returned blk_desc pointer
  * @part_info: Pointer to returned struct disk_partition

-- 
2.34.1

