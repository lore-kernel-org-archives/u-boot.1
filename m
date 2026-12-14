Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455B5606A684
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TTUwfJRD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfOhujor;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmpTdWmy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1ECA8406C0;
	Mon, 14 Dec 2026 17:07:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_gGP7op1ENE; Mon, 14 Dec 2026 17:07:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B7B64067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268056;
	b=hxm4mLSOcfe4+Xyy+re7BXtmdtUU7RaTlfETk+dtloCf6gSn07qBOpYPj2ptrXGFyvgQ
	 FjBG2dbneLSovhp9WKjUh6EQIPAGHYD+cBdu0VOjFQAGuKAPP2oF6zd9jNdEaHzHd9fh8
	 qhpXO/eFyI37kzzdCMOxsv+VrE+mrNZwa5Tr9VJK6QViyznaav1duxl2YBO/6Z6Ih0WGj
	 zWcZGXCRuizV7BqvfgfMykJlTCW7ZdfwlFcNihZSWDV2MFGhRZJXwhkuvK/lfqrN/qB2/
	 gBFZ8ql2WctDAedz048xOdb8/2z/1CM9O/ToVlHQsu6+cXm4H7okZnFg5BKbqUSKTFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JM6og/1tbguvbB1U6qPH6FVXsZrhRkpUBuIAdc367fk=;
	b=dMhnLzHiIwiAdCCI9qSWtv+KLfxrSh2aWbyiY36WdRbSu5Q3SlCwH3bkd7+yyId6AtVu
	 dvd+TByV38oKbcNMK2wfI0zRgOc9ALFQPCySx5ad9SJWZpFf2V9XuQ92WvLlqLM25kVpc
	 sDieFHxkU09RLX4/J+WotiK6WEdLP0S7z8b+c9mcxY7zz65T9Oqzj1p2CK3m29fi6eEYj
	 yG/aFONbhqpE8OQ5ja/tuHlDxuMaZhu4eX22cnwa2zLL9SVjl8p0in6lDeVPKnyZXIEfr
	 k7GchXjmciuWW/Z36RkxjRrhCZt2hwpQf6lMwDYgMvAXR8Iew7lUU2B29U59GKCkDCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268056;
	bh=JM6og/1tbguvbB1U6qPH6FVXsZrhRkpUBuIAdc367fk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TTUwfJRDOwvQ8jjkp0+4xI2wFi+vs9cYRngBDWXFb+Lrmap76dMeFxwBxLRWmn/Wk
	 nhlgll0g83nqDKhKkGZ4faZi7tlC1vPN6lF/EXvDz3qaCzqiknMOFho/nBD4W+67Sf
	 VSuKB6X0wNHIl057fPkGJ7VpeAOwN7/RwcCgIGakFawYdkTZvWc4v/L+7rWCw31RrS
	 q9WYkW//ispG8ncdz3JJj65YMAkDAKPtFGkSncznL5iW3jh59XO4jZxrG76pthWDJ8
	 yWuJlN+XVmLpXVnNsZnPdmKZ/RXroNz19YEZrGf2f5n5DE4hAXoRTtPHSChjpjvwX9
	 OfG0pJJwPhUIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B7B64067A;
	Mon, 14 Dec 2026 17:07:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 39884372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B80B60A82
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nj7tf-52wrnx for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 51C5260A55
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfOhujor; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=HmpTdWmy
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 51C5260A55
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:33 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBKLx1298454
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JM6og/1tbguvbB1U6qPH6FVXsZrhRkpUBuIAdc367fk=; b=YfOhujorxaG/+sIo
 GVfMvlqPwztIXrLDMJWshnIhP3kkFSuUMc7VcN6l7NDCYYvuZ3XPWvJrf8AvQSc+
 DtK4HVePXhmFrHE3gzQNLCtdu4t+8SbALjKO/fC0XSxWD7YcAOLKqc1ySJ0mwp9v
 PeLA+pxu9E9bd4OzLw7NrZrhg9zimqlg9Fj/6odrTGVxf31Cc5wYHBO9uMXxQjyG
 XS+Mb+WcTlnS1yeHQDhTAodgLJpLYa0lZFG3PtiKzpZtmwN7Q0QwXVWv8zae/yIs
 WYIx8rLkq17UkjozNhVRlMnAnV2LLNR7KNM54Io4+4TZZ9hzAsMawU9K/1olQOLQ
 85tFhA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vskcew-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:32 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so3162000a91.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268052; x=1797872852;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JM6og/1tbguvbB1U6qPH6FVXsZrhRkpUBuIAdc367fk=;
 b=HmpTdWmyiCN3USj2ioDgReMoCpFwqJ/9/dIL7RSf10xPoKBAI9fSM46f3+gjbjPJJX
 JbI0fNk2U8638eEtpJ2fZgqA/u24Q9D/+yhm+JH71gEes8AEUC6f5ARxhdRVZVFseFA5
 s8PmbtV2kcBJBFnZtjv1+FPYwO5fyC13ds3N9X2+vSIEVrbxu4VNTdIlm9KgiHr/A0oz
 a0CpXn4DvJwIW9r3bx3gOu99U8aEc8HmJeedh2j8T8FNMZh8r1mzXJFWYjY1Qg5Pm/Cn
 WxM2hhMk9Sop3M6HOKOW4e8h9MC8Dda8jax1TD8/csVytNt2pB31+GUU1bBL4q2yghxX
 Wt9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268052; x=1797872852;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JM6og/1tbguvbB1U6qPH6FVXsZrhRkpUBuIAdc367fk=;
 b=gM/RHekCEEJw8PgC3YruTlgVc0D75vzQ8/cpIDKA6qDccpNtXWG2kf7GtXj02zly9V
 AL+W6VZPfm9eIkl8D7f2h3qdRRtnVLtHTRD6RjSg6L7gA+fwKJGW4tal5UIo0ZB5p0Kz
 iiU1C3xF0iwWueqiDhxTJrhOWGYOk84UTdydyvlyVe7pziSlGVT2G3fAHrE12+Yrvgo+
 72AVwps9eUTTltd29TycZ+2zucq452V7bhb6U3vHf5eMoAyFpf6aALuHEF6eDOG9JN0b
 xEoLBSwk/Lc+5wETL+i3grN96iELhEuSroh5+oiAoXzjZXB/QtIlvDGEosDIWy9QQtzV
 wXbw==
X-Forwarded-Encrypted: i=1;
 AL+hErHwB4ibfDP+9bXSvMX2++kRhkBef8Mgh/7sKJdg5vy1G/XgPcKyubG0zs7MLmwOx1ngS5jh7XQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHAg+Mgubrq79/mMzeemavJcN0d7cgLQP+YGlF3VpASGplj99C4
 IwmURsXkDyyJIfSIUCUd0zwmBQXJLO6T043v9v0Iv+6Qo2U1EpyNN7ohpsr0VWfF/nDMmPDJqc0
 JdM0ycM1sKRYFuB2hTOoy7fh0eMPGizO19emFsThVNotfhlt2ene36wFlGrCm7RqyerxbQmU=
X-Gm-Gg: AZFdTZeEjt1j4DaxZxUgJZEQORmSUfEM84D3tbCwU7ESu5GGbKnMTppnodlHUYrkWZA
 mGsmzIyFFOVlJkP9v/Whd+zNgaO3NbwYEtEZk/FK8ZDUQG8zgQJoQRRpP8toqpi2iA8SMuUfkN4
 jtya7PJ+eQ3xRxrHEAs7Pq0L8/k/TgVPU8SvkETExLvvLZED8hbUbpGndFjg/BKYaBO3Sxk4pmT
 4dn397BWKAgjQT+BBrGwoyrYCGCuhFC/th5rpIHXYWw7n8yt120L/xY1woga9kiktKO7NwO743J
 BJhzaqQzUXm07IQkhTolThjVERbxpu/+7wnBvIZj3LqXv1PoMcTTWZB+974NOLUWAuSKAPx1GET
 mWn8AaiRw69eke+Refy5OhgovE6fYEzr4hKlCIw4NlxGoHFAq2Q0G7UyDZDNTZWZOkdh0h2+TS+
 WAIqGdxO0kpWvNXRZJ3thT2Y5NPGXHEG5AxFJ8G329suW4EOV75CzwfLs1H0XS+UdNI1jYdeYNj
 s9a
X-Received: by 2002:a17:90b:264b:b0:3b3:b71e:b2e7 with SMTP id
 98e67ed59e1d1-3b8e9fd8d5dmr5131965a91.36.1797268051689; 
 Mon, 14 Dec 2026 09:07:31 -0800 (PST)
X-Received: by 2002:a17:90b:264b:b0:3b3:b71e:b2e7 with SMTP id
 98e67ed59e1d1-3b8e9fd8d5dmr5131920a91.36.1797268051084; 
 Mon, 14 Dec 2026 09:07:31 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:30 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:12 +0530
Subject: [PATCH v4 2/7] fastboot: block: Add device selection syntax
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-2-645c4b448c2b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=4785;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=K4RY0cWXvzJDdaF7707VHwVw31fy3G3BKXgbLa0a9AQ=;
 b=PeRrYpBNIkwq34kwvO8PPlZs3Sn+X7pAO2OnnUL1GoDWQ7juuBKXqKspy7+DbP3xV7Zn0H0F3
 tlh1xEooNCNAtiKTZmfPzQfdibe+Y2zTbXvqDOK1jZj/Ucle+h65Zld
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXxApSz+3n4E5T
 CkPPsRvZm/qbI6b555G+tU0l2KnMcYto6eQI7RzbVwfLs7MfKuFslb++G4q/1fEmuC5SleOQkHD
 AKPGunKtqBNvvRCmvEyNcngE2uRrfHQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX2ruvH4sA+MXE
 KHD8yMrl5iWFSe5ArLYKAIYKL49vWutjWUkDvnnuJhAEoinAyHnGLDblvB/Sx0HB469xsd5iiZ4
 9u5exeDQQzT6aqd30JBqamfbvfWuzvmPgEHIJJCqRietr//Aenp8/faaOL9JOuZYxyV8Hg8gx67
 S5T3DD1eeK8b0OEVAbf/4daLv6fr1agFtMOGHV/y9yv0zCBB+E452caiHeUhpTaXmzk3ke0OHUF
 O5m+fD9DRMssyuff5C3NQrczhXGbZZCbkPTxC9FbT/q2JEPwyAPaSuNmXXpsjVmrMN02PYl23uf
 yprFGMDeyIlwL3/bjT8TYLdYESTmGVZe0Xpyv2dSqGAayRVy69OS5vg+DfsNTgZlPHJ3wIFw+vH
 KjRElVcIcnYfm/UuqRCXmUi3/t3Ylu5Ls9BJRIrrYIRwWIqOYMF+kefMtpqY2wrs4OxDflZI0/Y
 T4jvQmr7pQQsqfdwk2Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b202254 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=YGTDO3F28l4xf252nxEA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: qMxAUpVnGNzcOuvVBy-keTdRgN1cFbkL
X-Proofpoint-GUID: qMxAUpVnGNzcOuvVBy-keTdRgN1cFbkL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

A "<dev>.<hwpart>" name leaves the device on that hardware partition.
Switch the default device back to hardware partition 0 before using it,
so that a later plain name is not looked up on an eMMC boot partition
selected by an earlier command.

Example usage:
  fastboot flash 1#boot boot.img  # partition "boot" on device 1
  fastboot erase 1:3              # partition 3 on device 1
  fastboot erase 1.1:0            # all of hardware partition 1 of device 1
  fastboot flash boot boot.img    # partition "boot" on the default device

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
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
 drivers/fastboot/fb_block.c | 38 +++++++++++++++++++++++++++++++++-----
 include/fb_block.h          |  6 ++++++
 2 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 16b94b8a0b2..9607bbfee65 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -124,6 +124,30 @@ static lbaint_t fb_block_sparse_reserve(struct sparse_storage *info,
 	return blkcnt;
 }
 
+/**
+ * fb_block_get_default_dev() - Get the default device on hardware partition 0
+ *
+ * A "<dev>.<hwpart>" name leaves the device on that hardware partition, so
+ * switch back to hardware partition 0 before using the default device.
+ *
+ * @interface: Block interface name
+ * @device: Device number
+ * Return: block device, or NULL on error
+ */
+static struct blk_desc *fb_block_get_default_dev(const char *interface,
+						 int device)
+{
+	struct blk_desc *desc = blk_get_dev(interface, device);
+
+	if (desc && desc->hwpart) {
+		if (blk_dselect_hwpart(desc, 0))
+			return NULL;
+		part_init(desc);
+	}
+
+	return desc;
+}
+
 int fastboot_block_get_part_info(const char *part_name,
 				 struct blk_desc **dev_desc,
 				 struct disk_partition *part_info,
@@ -146,13 +170,17 @@ int fastboot_block_get_part_info(const char *part_name,
 		return -EINVAL;
 	}
 
-	*dev_desc = blk_get_dev(interface, device);
-	if (!*dev_desc) {
-		fastboot_fail("no such device", response);
-		return -ENODEV;
+	/* First try a partition name on the default device */
+	*dev_desc = fb_block_get_default_dev(interface, device);
+	if (*dev_desc) {
+		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
+		if (ret >= 0)
+			return ret;
 	}
 
-	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
+	/* Then try <dev>#<partname> or <dev>:<partnum> */
+	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
+						   dev_desc, part_info, true);
 	if (ret < 0)
 		fastboot_fail("failed to get partition info", response);
 
diff --git a/include/fb_block.h b/include/fb_block.h
index 189c708e2f0..8bbe58d4ff9 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -12,6 +12,12 @@ struct disk_partition;
 /**
  * fastboot_block_get_part_info() - Lookup block partition by name
  *
+ * The partition is first looked up by name on the default device. If that
+ * fails, @part_name is parsed as "<dev>#<partname>" or "<dev>:<partnum>",
+ * as done by part_get_info_by_dev_and_name_or_num(). "<dev>:0" selects the
+ * whole device. The default device is switched back to hardware partition 0
+ * before the lookup.
+ *
  * @part_name: Named partition to lookup
  * @dev_desc: Pointer to returned blk_desc pointer
  * @part_info: Pointer to returned struct disk_partition

-- 
2.34.1

