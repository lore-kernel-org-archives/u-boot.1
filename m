Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC371606A32C
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QAS2mUxT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XU2ZFKGh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJa/KW/F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A06E8213F;
	Wed, 16 Dec 2026 12:18:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JrtlYW7K1bOP; Wed, 16 Dec 2026 12:18:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CFED8125E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423498;
	b=JNdbYgHWfKjSCuwGJG9XOvmekiEhj7SMe7xbiQE0XnZMxwLAoSENhgJ34oAaN92ejpUC
	 pIfu0P8xZ21iROZkzYj9+ENp7txJgY9PQQ+VaCjwQrzt+yci2mPqF4UVU5nWkyKc4xh12
	 D4VgrKU1+Z78QO98OPMuVtX0tyDMbWIOGeQeot66KDaLIGSo8/3d2kud9+ZOeNbTNYWeA
	 kRYEY5/8OPfIkvqY5SPv3H5mncW4H6DuFDN3YM1A/PfRpOg1WNriG1xMhlL8FxDf3oAHl
	 lbdiKSfZgwl8JpUXsRsdXDleV9nDgzEC1pBxlKj3u+nYhVYfR1wr9rO18dE3bslRNOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
	b=ZvV5UUZSjUcmq48nL9q8mibTRxKCDMhXVh07BzZzKWIDt6I4Bf9KMlVvYRpelgm0fRjU
	 vPFCS12ejLUwqEA70NjaHVBPqoCAp9cGaJERvFSw+tweAETHyDJlvvsK3HDgZL5kVbllq
	 430vppFXvrJ4MV+xTM0BklErhTTQ7dgjdlzjUyrz041/yX0JEC4HaNBtdQ7MaMDZjbeAw
	 RS40cwxCdPpsahKSjhPloV26WnnBV5gc7L70ptumxPjnbcDw61EEYSxSyqjGjfyE5N/ig
	 3qnM95O0gzqVrITkjVEelRX4Jev4vc73+v1RfSqwdUGoO9UCGxcZLDRVYUwTQUMwv3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423498;
	bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QAS2mUxTqTFm77cPWXP/6EbbxkBprrgdkC8T7VJk3cGuL0ix1BPmrQF49JOjhtxA5
	 7GUxifX2DyeM4QY640wORF9uIaq+5iwVpDYoMEB0itlqpDFP0J53SI0kEH8D77Dd8i
	 05FKLD3nnl4e0Ht4aqaLmdFbUbzYafjIUYVScHHZ9QujCrIloACl6nFWHMXzr35msj
	 yiOT+clC41ILpDdZ3BmmqrH+8UmawKQxXTICRNY03Ggo1pTTez7g803v9TB2BwW3vX
	 poa9bPWrNY4itF6Hc14MLzYc23PuTo+3D+rOmBhktM9PfhX6Ml6i3z/P+XapKJcp77
	 uGEGaGz2ItJ6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CFED8125E;
	Wed, 16 Dec 2026 12:18:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 722022FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 701BC60880
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Gx2Fn8Za3AJ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 24C9360671
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=XU2ZFKGh; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=TJa/KW/F
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 24C9360671
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:15 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb3Oe3380445
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=; b=XU2ZFKGhFa2UyD8f
 Az5qCtsMzuZRe3rgC/SjjAZy+Sawscj/SXDRK+ioBKs3I2BwkBdrUrKBiy35iKSc
 Lc3/VkkNWrug+/TMWwryrtqkxhK7IcuszIoZzw91HQH0Wu6GWpnUZokjX5qYEvAJ
 goxdNs5Fxm9di2KUbF6kH1B+bVqEP0oGZdiz28NRZCV41q68qew+vMgdvGcp7/1m
 bDqctAsEsWY6362Td0ytGAoayPMZlHXej9hbtN3ulnYgOhHAxildGd71aTWlxi1/
 0Fn4ObUaSLwJD5pcZ0cB+ZtbBdFWygWfvhaONXlXc/RizIj0yFaM6241TB+kbbGd
 JFiOig==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a91av-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:15 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce1ba3fb3d7so1092935a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423494; x=1798028294;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
 b=TJa/KW/Ft6C9Sm+G+kjvBxvC0zWvYG3qxCAD/imI1IGhcdc2tc0+ELxy4e6mgSENJu
 1GyjBQbGQk1xQSF8wThiTnBxsujg91Vhl476YQAAu+DqGtRaJci+Ouh3fZGyQ6kdDkXE
 LBrpDXdEFqmB/mV81gdh6dCBfYzcebxNj7IsBg4FswDfOuU2wcEVU4+Il2Qk3WFIlZWI
 KNjnWCYyuEsLQSMYAkqdkt5r9tJbTpJtxqdg5dr76/kGl5fl6Bc82xmuDkN6QEx+06F7
 C6D7SHbvFd8sty+5qAKLUN2Cdu5KrWsKRjytirQQtps5tbfKBt64GKFMRw7a7HJEfSzw
 B/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423494; x=1798028294;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
 b=Yi502xKPUmFjJAgxaIhd64HOoEyWvct+Hscs4TBhCKqAAz2sf7Jgk+OEx4QqhLzACd
 FWQVN9MB+byjN/a+Yp1nbU2rUDPmF3z7ySyzw6ZozMXvv19xBhaxkNvJ5SycrLqCS+6m
 VwcWQcM50RsvBExk6pXgkthq+Kh2Nnz6htDQDXo8aHhGA/hmKtGspKNLRMgd4WE98bjt
 YxUae/GS+KV3vlb7NLDZtIq/BLGN9Fmn048IF9LmzWmnHbPPd5oPitEMAOGsZbAvWImV
 Ae43s6Iz71UjKDFlEknE9ye+OcwbcYBU5/IWKEmkBtos7rake9TLN5HU3wf+rY8mBzDH
 RrQg==
X-Forwarded-Encrypted: i=1;
 AL+hErEKDiCA86nLjmKjOGEcn9J7UC+35/r0vyKjEAAI1Fm0paiGYfqU3wepuGWoTAeknV6nZG7oSfg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGnckLJj8Cv9yBsvJmOpOcs0oy6HvrrwQmWBWRnoDuEveWOmIRe
 26zDUF5vau6Ll45lxbWyvP113ssDm8Fxf4FJFUOP5Gi7usWooVRwNnN1FnMgR7d83Bi0C0lHaNI
 GCHyFpBKPnk1YDVaWtAfvOWxHy+xZ2LezJjUImYOFudjacNvtikgIYhk00Ev47UtniRSc6X0=
X-Gm-Gg: AZFdTZfdzYjryoYBkRlky3CacqSjARYbHqeJoP/U+uycWMUUPNvtwOzdXMYabDZCrNm
 e3TtD2SYkamkFsijemFsi54GYIuVTEd7TOEcT/nhB4CLwei296uABzvYTzJfIutRwqnjf1Dqpmt
 f1LDg+jiYxEfdTDkh9j7LcLQ1HqGpYACYFHe/rgVlqHmcPOdI0NiySt57q+6D2aNQDR8AiBfsAB
 Laj+a3MnI/vxGcxSP5yzmoABwU/zzN758geX/PDEP5aveD5WtMrbnXrP+YoHhQPtxg9m9nop6Nq
 BVgXUE1z+1EDu15kaff0qFWeWZyf5IqXWWUqaRKVc+VW5STwZCuoec9jyNA2LXecLxJ8JQUMOqs
 bm1c95tYeoJsWk4jvN5gMC8J3dVUdepVkMGn39vI7TbXuTS5nXEnzYCqFywEDXEuj0+MpCr6sQF
 hczD4JxQ+8fSTuxCsZ2dBcTRA5Sb+ZQZDX3AkGmT/mUh3jAVKuigs+vnnx46DvrSZvuumukEvtW
 xytByu5k4f4B9U=
X-Received: by 2002:a17:90b:1649:b0:3a8:59d3:530f with SMTP id
 98e67ed59e1d1-3b94c9d48d0mr1855285a91.57.1797423494331; 
 Wed, 16 Dec 2026 04:18:14 -0800 (PST)
X-Received: by 2002:a17:90b:1649:b0:3a8:59d3:530f with SMTP id
 98e67ed59e1d1-3b94c9d48d0mr1855247a91.57.1797423493691; 
 Wed, 16 Dec 2026 04:18:13 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.18.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:13 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:50 +0530
Subject: [PATCH v6 3/7] fastboot: Add GPT/MBR partition table flashing
 helper functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-3-d13d53e8806b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=7078;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=mXhXEczn9S+OsoVI03gU3cxhLJXxk3QOU6a1Ph3oy88=;
 b=xoSBrAP01UpZ6z9r/YgvaYxgcPOkHJ3Cr8p6mJerxi6JgPzY2std4QSV2e2iQAV8kjB+KjghF
 qwda+7ko0bQCIiS735SWkNX+EIKjKuEBOZf5NOKG6U2UyFD3QnG92Nk
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228187 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=RhEiN_cNlTpCOHLWfbEA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: Pi11UqbSXdOKiG_ZVPBRxreFrSQ9r_qE
X-Proofpoint-GUID: Pi11UqbSXdOKiG_ZVPBRxreFrSQ9r_qE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX+pmz7Ys3FaYu
 xPvn0U/zGJmth6JJhPkMmVutRTQxqdglx3uoZJz27uszqZarMe9dHLbZyhfRugN/k+BAi+7NjBG
 JjQete6RQ4DqO1Lqu8KkrWqCTOWo77k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX5gBvwjaZGP6O
 5h5ry7iYSDBwQEbd6+du9Rq6PhZ6ak4cETitFMxPvbNFIitlmYXn9GydmGTiZSZf3nUwOgARkvp
 bissW9PUVrOTquq/FDwSWSEsO6y6aHLKmPQL56z5bx0WAfkpCIKp15jQ41QfSKl7ZEtzmy+bEoW
 ferWjDFK9HaAhRIo0KDpz69/TU/hqylYEFuBEjM84ayTiUBmjgFBcX6i2c6S+I+eoxANfNTCjaj
 uLKV33iIYkZ0MgHnSxBFyoE2pH32PDwCIjnq5aWZCss2lE78sqg5QWC7TbiO3W1KrwNll6oD0y+
 Uor38N/7vjX7m0I9NmI9zYJXZs7Jye8P0e4ZKu+8ZO+Zk84Af98tyExdK29ZKelShNLI1cTp4Dv
 r+7tfY7r3+RpJp9FlfouAa0ocTMMSbGlAtKkq/D9B0E0ckbLguZ/FSOhN63EC4wb67lphAXhEtN
 +XNLC5SqCm+oeCP6LVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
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
index 79a5e2e4ec3..1131065fbaa 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -320,6 +320,50 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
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
index 3b1abf647a9..18d396f8cac 100644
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

