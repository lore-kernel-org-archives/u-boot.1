Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A487F606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y5q0y8gE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJ7PMbgU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktmEGBPq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A42A60AA5;
	Mon, 14 Dec 2026 17:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2iDNyK_W8ED4; Mon, 14 Dec 2026 17:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90E4060A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268085;
	b=gKl0TwmRffhpxSKhygIdTzqcV/KdmCWYhdnFradY283ZpceppVGvvPfT7980vCwB0YVl
	 1CP+0CbjanqWir+sqdXglfGNMnWCf2DR3+9hAGmV3dy+HmaeISVJjfnBq6dgk4EmPzZ9/
	 nzUsYgZZZm2qvSG7S7ZkNiE6UfCH/skbwXkoFb/TtfpwW1f2uY+53DP6o2W8RnT4zDuZD
	 GT/c+bYyVyP26mLfreOdA12vmb6XsuOTEC4erh9AYGLLopjnF2BkP/yJODv93cD6x4O+k
	 eniXaXbF+WVTGLbHfAQwIQuscR/tl3ch1hcObmcluIJA8zV0JEPisF8QUQodBH5Bkmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4SKHtvoanXRwDQ0gMYO/ScWW9L0E40OfWcTPkWTdya0=;
	b=puOEiwzIqL4VUvBIE5a+y0yw9acbznNScZP94dHFewEeUSt17Q5+iZ7L3e7v1oteNgsg
	 UCTbfKyg0Ly0Krk1mdRj4DIijbvF9I9DdYjWxZyHeynH8/FOmkST0ur3nKeLPPLB5kOyx
	 NHUr1ehp/fgcGayvB9NT5Z2G2vsGDol9+XJKYoSOHzmktajfTTU69AJ/fxlOrSHMESAkA
	 eyRl4HA3eOkutLcIPScdbXfFMdhXXTOqUIGe/s03QyRO6A0bD1DUpme9uBRsz+G5uxNQB
	 FOZxi9weucEEihZ+XvTNBS197zT6Wn6EhwpTStu3NjdGbMeDakq/O79bkVHY3NN9aDg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268085;
	bh=4SKHtvoanXRwDQ0gMYO/ScWW9L0E40OfWcTPkWTdya0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y5q0y8gEBDTocgSXdcjpMrlEoPiR1hIKufB+lZqBo9wWXT6/a93Yy4Lg+jvHp4tVj
	 KuyxxxH7RHeMKr14QP0hptNsv9jX3g201cHbL1AY/iphgBGgrWYK918u+RWYmKbNuK
	 Pd9YlAGtQB4lxRDcPt6RnSbS67A7gY/E3MA4VHLHg/LkSyQ8whc+gdA+uHk0AbWaTM
	 g4KscbKqSs3n1C4tQA0unmcdulMRXJqykz7TES1Qd3SZclFM13XWlgWzLAX5puX/7a
	 rvtuId9oewhb5lWs2vUcUHxsnyb9wFS13r74rKCkCToDyXCyHVgnNxKLHiINtqsYSh
	 WBcu+lsV6fPCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90E4060A8A;
	Mon, 14 Dec 2026 17:08:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A6AC25C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:08:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6FBA740131
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:08:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fm_mel6_9xN0 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:08:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9F12540076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJ7PMbgU; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ktmEGBPq
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9F12540076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:08:02 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBL5B1748487
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4SKHtvoanXRwDQ0gMYO/ScWW9L0E40OfWcTPkWTdya0=; b=VJ7PMbgUIZlxaslY
 w5ivmlDTXzJNX9IfMcft3mlGx8ZejObHZtr83Fnr7XR23iMbN8oIq1YTvI2HhmVf
 g+M5MGeeZh0mtLv9H4928jxUK1RntULFmXtZIHrx3WQNwrZSzbz+GJ0LydQTsHIY
 j9jtbAJp5ryuuDukORarYfgh29OJt8nMsDT9o+vTRvXvph1H7aRdXj4cNax3B92A
 BzBf49+/Ksmei59LXnnOmYmu/O6Kp/GdfRtbLezn5Zv1v337nYKjtKdUfGZ1Y/H7
 iCysXDm9+d2W9lnQ61Qs/I/JhoJNoEa1iQKJbVqTg/4zAXJsJ7o+8cpfOS/DzE7r
 730hkw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gsf7k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:08:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f495a7a0f7so23840815ad.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268081; x=1797872881;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4SKHtvoanXRwDQ0gMYO/ScWW9L0E40OfWcTPkWTdya0=;
 b=ktmEGBPq39dw3h5SvSwRE73KVBzp6dHrs/sC7RMaxGPJxXXFiSsCbwnJcoFrG/phat
 75CJBsEHBtB9uEbcPM2neegcveEIkAFv4o1d1Yvv7uIcMySnBxv704MdgzFwWle6mf7C
 HL/5b2V5Wbm2wXz61uf+vOF7cRs82Pa1WTk9OOBbyMB1YAdNOhixLIGuWkCwBVA7v8sn
 DBJac7Z+O/qCwazLTIBMaawIl39Um7mVWSTH0koOCJNatt+xtgDiWHqYKweulcZSPUj3
 vBI8l4p318u6qxa3D04dn5Bn96ydt39s2ydUaNxwv/fF2o8i79YF8biySqtAGi65PouB
 +brw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268081; x=1797872881;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4SKHtvoanXRwDQ0gMYO/ScWW9L0E40OfWcTPkWTdya0=;
 b=lofwQEKgpapQK9STr1PGBQmtzhWXbswMsNIDkxJXVhTgcaQk4l47JqJo6HMCLnejEN
 M+Ip3UYwb95dE2UNIy6FAfskGYfqB26UanAVqslzNy48qHCJ84PE9vr+/cdYFu9UadEL
 Ba38SUsK609ryYENTit8A95UJ/DTPqAxBBcazzR+SlbCAi7nQvdYbfNTABX8Aw+IsXBt
 wa6B1miaxvyqqXJgUo3LZI7xVbObClTIP28Z52A5qFSeUArcqN9HodQ6k6aw9WNYjQxh
 cUGQJ/wB7nfZmbyIiyQVaxyb40em8YqBt++mzWkxKmpA5/W7Ax9TquN39bssXJpO+vwc
 gdYw==
X-Forwarded-Encrypted: i=1;
 AL+hErF2Eu9HCcq8WwuxbshNe4j+APU17lPsFVmEfJa07p1FdRzOChgNei81tzw42YGVjBP+1ky0nQ8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEpKvysGoGLNi3rUF8ywBjFDNA82PEAN3uUcUP8XVXh4AEL1ZR+
 KmXYB5nRpmv5VVknM+g34ERk56Ed7+1SCAeKkyNwjzW1jdufz80LIvz9MzR4jR2erOyT4+1Ctkg
 51qpHFBvXpPt3KubcABT8e89cvrfq4bK111lUY+owVFlmMYFq+Y47PsVoezFSh5SU1iCFy9M=
X-Gm-Gg: AZFdTZcKF7kwNcdrglPEDHz6hMHqy7ZMxld9lQaEiLGE6XfrMiNZz1lrTBJRp5c2ycP
 DMxi2SzvdPLOt4dqzVao9euF2saL0sQwsHLOwxEXVTfAOHE5QAT4dxh4vMQ29h9nrEtM8ELGMeW
 Uw6QbIRJJtAoFpOmABCPC/0BuW2jQuB/0PbdtoSaZNKfAIL5Meq5Bvfs2N7V1sxoN/XnSG0qj/i
 hHfYPDNR+XY8Q7laBLZC4g8MYxUU5I2YkfTjXEAq3GZfOhqBv6M3pDwRpu6ZG5cajcFHFYp35su
 5zzeXLCNVsm1LfHYif/AJ4OdF4/ehoujJ0NDvh+6gprB+jzZraykUD7M1R8Letsv9gbyWJtjPVM
 +FxSWyUV1Engdgof3o5R9QTrJTI2H1ja0Gwpo+4Cn4kIGiYTjzjVM4s/gKWePegqnSmr1VNjzCm
 WxMm67Kx1V6366ci5fANGIHlh9QOLM1YUYdwTvsrpI/9F1X/DKBObmuzua8TK07GIjmlL1adD1r
 inJ
X-Received: by 2002:a17:90b:3882:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b8e9fc13f1mr5064858a91.17.1797268081433; 
 Mon, 14 Dec 2026 09:08:01 -0800 (PST)
X-Received: by 2002:a17:90b:3882:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b8e9fc13f1mr5064814a91.17.1797268080893; 
 Mon, 14 Dec 2026 09:08:00 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:08:00 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:17 +0530
Subject: [PATCH v4 7/7] doc: fastboot: Document block device selection syntax
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-7-645c4b448c2b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=4022;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=z0bbY+HB/K0vb44FUQbw9Ecsgro+6X2oOsbw0x0Mlc4=;
 b=S1cYhh1LZ6KQTxP5685aN4pdU4EpdVrpTypv53Hnw2lEdXDBpFb1kUt36igPmOi13gyzwj0LJ
 6+0sjtQiRLJBS5LwxTUR++trgneAqBMqzTEtCRc35tjkMQJHSfWVJKV
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX+bKuJNqNuWPM
 NsnJyCQIcidTbt7jgCZd4twlBUCms/dem+e31Qlz+BfwBJobve0QxW/3bheb1/PJ38meqSmgGiP
 uVw/v9E7nV4kpLnGn7gknLri4mvJiBHy8MUwgri4ksoKP/b6HfTwesQo8TeKeSmIhKuo3I7+zCu
 oS/F3unaM/didtlWf8U+eJCwB8JNooL2bXuJkwso/B/ITXeF1lf0OEBFQfDe8H8J2KN9gsYp86z
 LHfbsQV6kZNAjz4crlS2nBDjceNI56+fs/VKL8AO6KgzwtoyRU27lrxXjXqjmZiYiWsXnE84mxs
 yiRimd9BZB1aqbAYy9gxHayi4aLQ+D/KpL6FLPlY8+qZMxXCNk+b9JAfuLTKnn2AFgwNGmkOksC
 qdYYA///RvmkCee/uj4mXk3WUKtbfBDSn78xeT/ykzNc1jOqRvJq8FsfbSv0NRQO0AdVK4lbV5W
 2vKbm36LbOPZ4MoFmWw==
X-Proofpoint-GUID: 69YaWTY-aht3ZN7hrVE52yzihs1wM1ox
X-Proofpoint-ORIG-GUID: 69YaWTY-aht3ZN7hrVE52yzihs1wM1ox
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b202272 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=RXTC3P47pOgkh3wwgWMA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXxup2qgWmh8BZ
 SIh9wJTGPAfr7FKeOquKDULOamsE58f7bDpcS9oByv0hBJ0Rl8c15xy8UZBQMd7XOcEcWMoYrP6
 vztTJegetBe/Rn8EnCggg71ySfzVvqI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068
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

Document how the block backend selects a device: a partition name is
looked up on CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID first, then parsed
as "<dev>#<partname>" or "<dev>:<partnum>". Add examples for flash and
erase, and note that "<dev>#gpt" and "<dev>#mbr" select the device for
partition table updates.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- Say that the hardware partition and partition numbers are
  hexadecimal too
- Document that partition 0 selects the whole device and that a name
  without a prefix uses hardware partition 0
- Replace "The interface is always mmc" with the interface each
  backend uses

Changes in v3:
- Document "<dev>#<partname>" and "<dev>:<partnum>" instead of
  "<dev>:<partname>"
- Use sentence case for the new headings
- Cut the duplicated GPT/MBR text down to one "1#gpt" example
- Mention erase and the partition-size variable, which use the same
  lookup
- Drop Mattijs's Reviewed-by since the documented syntax changed

Changes in v2:
- No changes
---
 doc/android/fastboot.rst | 39 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index 8e15f287f9b..b96d2366db7 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -195,6 +195,37 @@ The Fastboot implementation in U-Boot allows to write images into disk
 partitions. Target partitions are referred on the host computer by
 their names.
 
+Device selection for block devices
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+When using ``FASTBOOT_FLASH_BLOCK``, a partition is first looked up by name on
+the device set by ``CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID``. If it is not found
+there, the name is parsed in the same way as by other U-Boot disk commands::
+
+    <dev>#<partition name>      # partition selected by name
+    <dev>:<partition number>    # partition selected by number
+
+``<dev>`` is the device number on the interface set by
+``CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME``. It can be followed by
+``.<hwpart>`` to select a hardware partition, e.g. an eMMC boot partition. A
+name without a device prefix always uses hardware partition 0 of the default
+device. As in other disk commands, the device, hardware partition and partition
+numbers are parsed as hexadecimal, so ``10`` is 16. Partition number ``0``
+selects the whole device, or the whole hardware partition.
+
+Examples::
+
+    fastboot flash boot boot.img          # partition "boot" on the default device
+    fastboot flash 1#boot boot.img        # partition "boot" on device 1
+    fastboot erase 1:3                    # partition 3 on device 1
+    fastboot erase 1.1:0                  # all of hardware partition 1 on device 1
+
+The same syntax applies to ``flash``, ``erase`` and the ``partition-size``
+variable.
+
+Partition name formats
+^^^^^^^^^^^^^^^^^^^^^^
+
 For GPT/EFI the respective partition name is used.
 
 For MBR the partitions are referred by generic names according to the
@@ -219,7 +250,8 @@ from ``1`` and describes the partition number on the particular device.
 
 Alternatively, partition types may be specified using :ref:`U-Boot's partition
 syntax <partitions>`. This allows specifying partitions like ``0.1``,
-``0#boot``, or ``:3``. The interface is always ``mmc``.
+``0#boot``, or ``:3``. The interface is ``mmc`` for the MMC backend. The
+block backend uses ``CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME``.
 
 Writing Partition Table
 -----------------------
@@ -234,6 +266,11 @@ configuration options:
    CONFIG_FASTBOOT_GPT_NAME
    CONFIG_FASTBOOT_MBR_NAME
 
+When using ``FASTBOOT_FLASH_BLOCK``, the table can be written to a device other
+than the default by prefixing it with ``<dev>#``, e.g.
+``fastboot flash 1#gpt gpt.img``. ``<dev>`` is the same as in
+`Device selection for block devices`_.
+
 In Action
 ---------
 

-- 
2.34.1

