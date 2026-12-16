Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4F1606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1NL7k7Z0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeO+AUHI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOBjhPFg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E12782133;
	Wed, 16 Dec 2026 12:18:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NA4NkaqAKIXb; Wed, 16 Dec 2026 12:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F331820CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423486;
	b=CxseRgcha2xlikHDUy1/HF8Jvk/VbetDNyK3+KJHjBYVwCOEy1Zk26KPqqQf22hg4Tee
	 WYf0TjE1JW/K9CJ7nsFSLX9oJNY6WijiOZJmrWsQn0y7dU+lCVnIfHVCnoYzhPfPvvxon
	 yeb7Vzcf8n/L0p55foFWiae3Jj/+9atcoVdldwjGFnUfS3cHUoYfomQLSC3pvgutVfK5+
	 x+5q9faPqxToxGtDbOC1g2+4aLsdmkyslM+Pex5EkUYIy4ldm0PLuMcN0eKRkN8yK5bvh
	 W5GsmbsxPXmrdyvUl/fR4yXD1NSUMLoDFlrhwYvWTEAV1t4dciR4N/wJR+FVXGl6Fmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mP9N6iO6948CRegcbq6k9TpMg0f8TCqNIcRrDd+7n6Q=;
	b=h0VIQZMDkPHN2wCkHS9EoxoBoiS6wAxjs+/3EK8E4HMiJtrosbV1LhsA6mtnG/gRiRnE
	 GqukqS5mx5oZEX68W09JIqodlESQlPCLpGVkp/8mSOw+PdoujoQ+ZGin8LDNcCHDzRt/j
	 Ex0HUIwzCbAYREtWv6rNkz3K0PbKLOGWYVo+2Pu480M/+M/YOp2g5rsS0vhTN8wK9XO8z
	 trfPz62Kzwx0h3JywD1mPU++dHCJFUfV/kSK70QLzbDgjUcCTFpyMfYxV1qqDR1Xlu7R5
	 tNX7rPfggw2vEEqP+TaAB8kgAJRJVSzaKISJuOb0hMTw9SyZA74aRkbldzKXQidoq7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423486;
	bh=mP9N6iO6948CRegcbq6k9TpMg0f8TCqNIcRrDd+7n6Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1NL7k7Z0SoOKEd1pz7cYPSGs+tjpHytpwtVc77ZMi+hApSenk23eL/1zvZitzNeO8
	 QEjIl+K5RP1cwIqMamStHEuumtjkdJMoQIIolbympy5ucxAtsqtU1dFW7lD2TjaBKX
	 nMEOXdzzIM0Iq+PwbW4QORBUJuyB56CVydS/LRF25cRnz02o3RzmjQV89Ga3NUknIS
	 PiL16L1atmxfJcHdE0bpGZxKdETXy1dYytpJirCQzneSWePYp+L4fkVmYNItbUM4sp
	 BpJgtdqeYHIA3pIVIWDS25XbwDa58LnbPyGa3jTT5nAzyqdciUjqbf80eu6gzcePRS
	 1kEhxxzl/W3Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F331820CA;
	Wed, 16 Dec 2026 12:18:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89E281A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6FA6240680
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SNFYewOEIz1i for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 85AAE401CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=LeO+AUHI; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bOBjhPFg
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 85AAE401CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:04 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbRTB1405619
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mP9N6iO6948CRegcbq6k9TpMg0f8TCqNIcRrDd+7n6Q=; b=LeO+AUHIS+AjTSVh
 gVWOLOeedhVUhPRlXMbrKP8J0mhKAMkfejDmKPaaId2dY4OP1qxLiUcqqSTqksmb
 Ws7l2Fo6O98UcD9EiV7CCF1VgdNKYpqch4CtF5CL8cCXdqEcvtKV+pgmcvIVXxlM
 cijNfNkp9shUSDxSh5ZtSCW8AOI6k9ZjqfJcd+0yI3NKbc4a5eJaWYlaTT0F+eqK
 UkNfjWIeXZtdU+vd2w/dEwAKjlacSrkYOTQ1k2lSv4UFzeMTsPFAsQIBCfbLl6k9
 vKpkEnQVHNeb1VedtwYcJ3NmVLBxe/vKw5R68/GlZkjLHFwIbyBgqIl86VixSlkI
 F9wbkQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bnfu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:03 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b5361fb600so1840305a91.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423482; x=1798028282;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mP9N6iO6948CRegcbq6k9TpMg0f8TCqNIcRrDd+7n6Q=;
 b=bOBjhPFgv2Xz/jzmLqywF/3OI9GzQk4AUgHpeIH1GbzZui0e5E8/W980afkwLqCv5p
 fhb/uhah9CurWEZyN/UB3FqFiBM8n2hO01AUa1h1McWhKX4bqZNew8kdIxIp0FXJ9qqN
 imZJXROTGPggu2rUXmf2ij//WAE6dKOtsvl8FimVb2OmH37y4qcOb7h4HIzWAwZaSo4k
 GAQ2Pgi4RmAAcK6gTYUhGO+uh4YB1341htw68nysr81YuDOTXBZu2YEI0hXaXsnSHUPM
 t8oxM6k7TdwbhcchzuDe7+BuelVPkoELy52yCvUxJooHUcD2Rd1Qf5AWjehNTHC5R4zG
 Np7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423482; x=1798028282;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mP9N6iO6948CRegcbq6k9TpMg0f8TCqNIcRrDd+7n6Q=;
 b=2g+QIGSADqRDdBMvlN4aI6zRxW9/vBsiIdTaaLxQXbNtAKDg3+KlkNV8uB6MYD7UO0
 LfoylRBMwyuEOML5z+OCHWgQzIwaKnc28q6xF92uWJRjsvod1xDxY32DVsC8bNsllN4h
 VMyyqOVWHWu481CsULNPqJMQzSsmm28TEQMA/QHEs9shsVy2zP3JvJwyuzw7O1dPA+Jg
 2J2kcsoVcfVlLYNnXS62trDMickVoTL48mNX5feM9M0QtMXr/83KIOEZaG0YAhFjz14Z
 ZB7CLPXcK+NuoErHGcsYmB34BL2xm/rZcopKvHrMFfKq6RmOMxKEOaqp/IJpgZU3WYfY
 zmAg==
X-Forwarded-Encrypted: i=1;
 AL+hErF2qyzGzGdPX6/hOrjEUCKiYZmvlXatgAowu9t/VWYQ6mtCpBCpq7Yxsgx43GWOs8FRkBDeTZ8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFGgzBDYhjPRRJnoR4O+a5GWO7gJUhOoEYwtqkn6GsUYODkhaej
 uvkrfO860m757P5sysLtS0Yw9+sKSLPKtNQlFtU1wrGHUXFvNFblHWqOPhyK8JslbCa9NKmpOTk
 /Hq2MTdMI20FCSkeGoNL6wgBXaH7WFSdzdPouNERgP9LWJ9FYrUNx9qwunVsVTLunXadKXKI=
X-Gm-Gg: AZFdTZcLDIakYMavZepvySGQZmjYh/ZJXICpRvSi8YS2JqY7XWKUVd7cRJ/J189OYak
 23DB9cAyj0zcNFpa125kt9AkQzwAOolPuB0x21Fh54jVBDRhrVxOWAr6qlC+sOfbZ9JwpGzq9iW
 +5XNdyBB18IofnbnODf3fpZV0yHmDbJ4d99eFoXzrFhYlBF9svH2ucEoIiNeIOc+N3QfhuhhaRv
 NNXRA3o8Z/x6hhTkzj2bLMzm21BpJilfJxjUArYxKGH6XTXkuDi9GKRcPKVzjSQYxoi5wOTaL1c
 9CaMTrMWAHORk5cvrnGCF/gsdde9tb5yTM6PWIg78fESMcpu3mQ+tCgGqmRlX7WmV4YsIy3U9CR
 MFBoXozr6TXOvj0oXRWaAsgmzXKBQ1v/e1gxSTBGmTzIrcwlREU0a8QQS4inQM3zgVt7YHwkIYc
 8pU/bdBDS1VJpToAkcd62Xy3qv6Q19ZINsY6GSZs+RSh1/mXvch4h2xgtoJaDffylnqWJY6TZiw
 X0C6P9mBSvXYBE=
X-Received: by 2002:a17:90b:1d50:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b94c9d24f7mr1674181a91.50.1797423482502; 
 Wed, 16 Dec 2026 04:18:02 -0800 (PST)
X-Received: by 2002:a17:90b:1d50:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b94c9d24f7mr1674150a91.50.1797423481953; 
 Wed, 16 Dec 2026 04:18:01 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.17.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:01 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:48 +0530
Subject: [PATCH v6 1/7] fastboot: block: Fix NULL check on blk_get_dev() result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-1-d13d53e8806b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=1252;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=U08QqzTlIXG31dduaSQ3OhSWbUPMVk9LOBh7pisU/2w=;
 b=KAuw9rnoWvs6crTgk/DrxmdFbGsoA4WVhzxFo5okUahq/+bA0lVf8nQL/9ibdEYyfeXQaZDjW
 Z0TyDEnmes0Cfj0kcBPZ16DbOdGC+geaP6SgoWoorIR7kLUUq/xoAoV
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX7kX7AX7hVbRT
 JsX1guU8Jx+pLdbJiA02aME6Nv+xeaVAgftBOUWRgW5tSyTF+uKz5duNezFjxZqhqPZY858gf0g
 w24Q+j2MIm6FxzpdAZbxP2TcczvPn5Y=
X-Proofpoint-GUID: mHsoEQzu9cxaBkM_rc-Zjr9fEoL13qh2
X-Proofpoint-ORIG-GUID: mHsoEQzu9cxaBkM_rc-Zjr9fEoL13qh2
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22817b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=IpJZQVW2AAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=4B9Wyj1UahOe4sG0OTwA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX0Az5hSG2Zf26
 I+CvNwr4/ZxCY9rQiRN95YuUjFvPpSiEEaGeO2cXEwJD81wNQE302U/SxPm+fbvFvTTZ94OM3gC
 WEVX/ntmFV2v2JHiqTpjrpC05MfVd4bnjqPzJEWl3x6hMVHX9cEjOZsdteMHnH3PnEELBT/rNPD
 JY4BK1kyUUV1LIm/Bw9q/T4pE0pFzYbwjDwAO4uoZmDczd+0IkUoMRP16CbZbdvxb+K0hxR6Zen
 2eAAsqig7fQPSNq/jcpDWiJFzW/ikawbz7hV9sAC870lmLjhoo3R1ZqbWyU6K2z7vGmFAVHL+y2
 SdqdhADzRCOasx6orJANF2JzcoMwKQCHjntcPJ+hRWej+FTOFW8EZCoaqZT4UTP50Hqd5Up+wkt
 KJMT0Mz513X6kQk11j3SIXuFWrz3OPdtDmUfJAJ5DHcoqPe3N9eRDxF6w+NwOIPWtsn7VyfQcVG
 7PsjAa80XQ28egEPEjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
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

fastboot_block_get_part_info() stores the result of blk_get_dev() in
*dev_desc but then tests dev_desc, which is the caller's pointer and
never NULL. If the configured device does not exist, the error is
missed and part_get_info_by_name() is called with a NULL descriptor.

Test *dev_desc instead.

Fixes: 4bf92b541af6 ("fastboot: blk: introduce fastboot block flashing support")
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v6:
- Add Mattijs's Reviewed-by from the v3 review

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

