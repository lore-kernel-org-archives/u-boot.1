Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07A3606A329
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lVQ1r0pM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8HEpf0W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUVtVmEk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD18980D81;
	Tue, 15 Dec 2026 09:48:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yu_gLMsFiPH4; Tue, 15 Dec 2026 09:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB7FC80D13
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328111;
	b=n6gV0j78XFtCj61Lui0vXRUNc6I/ixbI+K2oetIAEYmTNy2wpNt3POoW4FenJh5FwLvK
	 txDlObhXpocGUmVJgvIWdxTGvASnNDfSqVUmYkt2f6Vy3CQhXa37w22KsH/AiSdrsZXX9
	 2QPdizozKIFRaeSAbXn21A3xW4qgYdDeEQ/tVp7Qi+akwUf11z9GlK3WQ670eeghF9vMM
	 JqnAJpa4q+Tw++dLbcX2vn+CTtP5vr8B/QdkyhPg5vecf0XrmAtliYTIMMfRA6uOO1V4Q
	 lL7BF6xtSkIDOkz912mDEuht6wUs/lhJqhx7GQE8jWDPiu6SgXnNHcA8R6vJhy3eaBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328111;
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
	bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
	b=ifOOIfboJz3LGPLbTi0JziNTLAtPDEd+GOrwHPDi1DLJKG5aZBSzp3gw3F1AWbSmqJGr
	 9rzWHgUHA428cZ6r87uw0Ox0xt5Qv2rDWndsrCadxaRtH+AFoG7x5fSOFgMd1oo0tEBIe
	 zuVoaJqgzC67txrAbbZAzopV4XFQmsfiS3+K66MO7Bt3YyqY6ZVDo77b4d3fU63GQ5aKG
	 Gd82cDxC4Ek/Q6EA/qujlRCuHohswO+jZx5kwKX3VWa+nAVybrZaRESScTjUMIZEk8AQq
	 yE7859nBQ3IMkFUwtstMCVeR1as2g8TDjue8+Vz+EMg/HtBOtwxCcTviLLY0ObFQTXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328111;
	bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lVQ1r0pM/kNv/DFYj2jfzGKUXXkP7bod51v8uD9aRVjS21EhRmBOTH8RuI2LS8JAq
	 A2xGGCsqMtJr9etn1ekixri3utH0coJCdj3lQt+Jq5i9rVP8FjP6JCE+sxF+PZXAY7
	 vWEDohLkZsh558SPFfR7Ku5oYyzc1SAuhHSBgo5cuGbyBZcNT7tIYIlr++iya/OMA/
	 rT8ybhR5kXkjoP9FEmgsQMsBBKQ0btwl1jPGlLAumxTuLK0KhrQjrG/pSa/wkaiGqe
	 2ZyJfPDahxhJJw9foDYc6qQMw+ZBrTslT9IbFSlwVI5PIvdCfHytrjP3Hv/66aboMN
	 AEvBfwBxFsQKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB7FC80D13;
	Tue, 15 Dec 2026 09:48:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8616F364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7817860649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UGTHJFl-eDyl for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7820460AB1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8HEpf0W; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=TUVtVmEk
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7820460AB1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:28 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF9KYgX2932270
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=; b=J8HEpf0WgBg4F/Rc
 yi4tbBipEu7UprOoApk08s/Ywx9AgeE5Li3jyNw/VoynsVD56o0zRTQzr4/nSIKk
 Mb6FHGwwj8SCTEZv48l6maTlGEY9nzCZS8QhqZugiEQ5N4HyJzQV0GAzsJDks4Ys
 r4AN/pZIlkvENqOGz0+v7wr/xO7KABr/2RJSFiWLwQHj/Mt0fzna3ghQhHTxZ9kD
 0C5RpUJrzUjHFPfXx9nSfSVChwHQR771Mjl+Gh4ikyddfd8YCNVI+Uc1d57HP9oe
 88DRtHixAmHJPxJ0IenBEWmoaP3dYk+ZguTzUl1X7PfceV5DAlPX28uYlNe/T2m1
 e6R7hA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51hbt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b890462b83so707140a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328106; x=1797932906;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
 b=TUVtVmEkpQoELOY8z/S3nvkC1AeCfT99bpvLwQIs2aqN320kBX/B9hLWfqXWxl8it0
 /Nomar7op+z/DKKA7cPsHNIToZ8zCbiiyVFUhV0RXk+mJLP7f7cEY0kAW1NO9huB5qYy
 /PmgPBluaOZ0TWr0vYzXClOnQU+oyQ7XZZBrTf5BCGwPvu9SWcOSa2P8jzcswSiHT4Qm
 2k4vRSYyZ5d/pZfE7HWHcV+mPqGiOu0u1HoGrVW4OwIXOUFDGh/KJOnXtX0sz0Xwg9Wh
 Vl4HWPtRp5zljLmiEtfNS4uCOaZ9Y+3s4ycFocKU1HmKdXcGc1mL0C0Iv/N3HmLDeqMO
 DDlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328106; x=1797932906;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
 b=qqNecNh34KdfiBzaUhDQuwws5sb3rHl4SjiiD+RVGQDk66vHymCCvwuUB7zRdCy6cs
 nF1ZBooe/+JD9UKNDKXL/dtz4CtTe2mcYuULCJLWNMtsLBrcWcoXoDHIeD2roovU+nhX
 evbvA0aGdnZfrNQktNTVxX5OgX/jx9NKoeJacP7qqmksuCr5yd7C9HjHCTE01W+lR2+u
 NEPXX9lxfi2tCvCDeaKLhtvSoNaD4y90imnQQEzgCPdwNSTAGjX9kGssPwlUrHEbP8+C
 25+gXYVoMuz5Vk4x3MNPKI2LrZqoK2IgI9szPEmqOPi79u1MEg3fTXX1n6sLAI8zSpzg
 U9vA==
X-Forwarded-Encrypted: i=1;
 AL+hErESxmY8eoy3exO9aApzUUJvY8EnRMPbPpXXB6RWaThoR7r1PG1omdw5v0sPltf6d3f9ArGabu0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHhgCddZD1KaQw1Hs9VMd+ALXiGJQgkgJZl+IlBmQ4+8dJCHddi
 +uUQVT7BB2H+Ve/DiJ3yyeK7msy//JXw7Byolm0l5IRl3z6Di+zRP82TiSKfFCIWkLOoq7klevi
 zwi2XkM40pcHBKGsA4hYIkroDiy5SnmGkz+SqnBvck9SKn1FovN9gdPJ0Q0PgnxvzaBj4OgA=
X-Gm-Gg: AZFdTZe2vYIvYf8JBb5zL4MwXCADRgrWlYUKL4YhD9Bc9y+p43rlA7Rd+uOMFvx0cLW
 ckeZFeXQvACvhVmECC0Ajiu5DB9k8ytq7MTJTRUCxe4Vd6KAjQJv0Mqp5azVL0UA65U1SVULqEp
 r6xBG/2ex+vp/K1yKU7TY9LLavrNPiG+oe6afr62idt8Mh74KApUoljEvvFmpROK/qxQ5Fr3oHS
 Q+2JdrX+LMOi9Gw3DuPXuThnff4ryIWzAdDN3whehmuH91D8s1C8RJ3b6m48nII3YJ2dO3n5PFw
 sJR8pdm8cemiTMmP8FBz1O8DOkFChfHl5WsCkQUHgW4eAyODBaH6OiCQSYNUKcsujw8knIXmrP7
 I6VlDIph9P8F3sewkFbGju9QZK/SE9zwM3Zqgq4Tnh/rERgS5TPeTlrkl6vbjXkeUTTXICRJL2U
 NEeUFAbBimVXJv41G51wcT721Y1jTduusVUNwBU320JEprYwTKsYR/FG4QlFoAqR65YeIX8R4tH
 ZCVhw==
X-Received: by 2002:a17:90b:17c6:b0:3b5:e0e9:21d2 with SMTP id
 98e67ed59e1d1-3b8e9fe1bbemr6738102a91.22.1797328106099; 
 Tue, 15 Dec 2026 01:48:26 -0800 (PST)
X-Received: by 2002:a17:90b:17c6:b0:3b5:e0e9:21d2 with SMTP id
 98e67ed59e1d1-3b8e9fe1bbemr6738074a91.22.1797328105483; 
 Tue, 15 Dec 2026 01:48:25 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.48.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:25 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:48 +0530
Subject: [PATCH v5 5/7] fastboot: block: Add GPT/MBR partition table
 flashing support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-5-7af8fddc07e4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=7444;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=LpstZ+9scO+0a8s1M6uVWS0MpSZ02JYJn09g3Wr0onU=;
 b=gQ3cjS8A9QOR2PWNYb6fpS7aSx3EESawlD2jy7n06Xly2X0azaE7j97nPzRybUiSClaHUXR/2
 jGbkdPET23DAjRpMIGYpe65jnIYUoLFLzEKndXC3pAKV4aZ6LtoNznt
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX0TKh85LNhq8D
 sfOSa4yGE2N+1ajt6UbyE4LPFDBnZL9JP/w0l2ASiY9xxnU9qej36xP/oCaNemNMoK4sYHf8H4F
 Rok9V+rGNte+3tce8Oxxun3ivdVGFpkb2QU1i55cvBHDWGM5cdhDLeOlFE2aqo3fytcv9gQXhry
 EiKYYtL2UKtlVqX/FtN5FIxEHrOkDo0aN9Q0/jrzqMPWJqKYmwKdnr7QD0E6J9xBA9uwrKhr3ql
 8cNm1t5gYFw7uzxxMHaf2nIrw8DmgjScG4pqZY2CzX1dUTuf2fmhlzb/iZlU/WX3c1zGJwP3EVR
 OgFtYQtSr2SSlLlUqEQuEV+WG7QE3alVBjxavNQ5urxIMZJiGpYGQ7ITZlW00DW7qreT7wikEuf
 aWqcVV+SfZyknTu9nvaa+76PHcVABQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXzDAKewqmFowh
 IvffdBuC+E8PWPtSxdrhTJGL9uywFUgGd6DsNQKz1T606vdfwqbSTaH/JIaFtHbPVcgoW74ZVcT
 SKdNgYjM+qvdsbcBzrJdg7uOrPFe8U8=
X-Proofpoint-GUID: HXcPx9sOi29PBN__VXi8bzljWq2n1pwE
X-Proofpoint-ORIG-GUID: HXcPx9sOi29PBN__VXi8bzljWq2n1pwE
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210ceb cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=mxT8Nfj6f3pUe2hrGAoA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for flashing GPT and MBR partition tables to the
fastboot block backend. This enables operations like "fastboot flash
gpt gpt.img" and "fastboot flash mbr mbr.img" for block devices.

A device can be selected with "<dev>#gpt" or "<dev>#mbr", matching the
"<dev>#<partname>" form used for partitions. The device is parsed by
blk_get_device_by_str(). A missing device number, as in "#gpt",
is rejected. Without a prefix, the default device is used.

Update Kconfig dependencies to allow FASTBOOT_GPT_NAME and
FASTBOOT_MBR_NAME to work with both MMC and block backends.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Use blk_get_dev() for the default device again, as it already
  selects hardware partition 0

Changes in v4:
- Switch the default device back to hardware partition 0, as
  fastboot_block_get_part_info() now does

Changes in v3:
- Use "<dev>#gpt" instead of "<dev>:gpt"
- Merge is_partition_table_name() and the device lookup into
  fastboot_block_get_table_dev(), which reports an invalid prefix
  instead of ignoring the parse result
- Share the interface and default device lookup with
  fastboot_block_get_part_info()
- Drop stray backtick in the commit message

Changes in v2:
- Newly created in v2
- Adds GPT and MBR flash support to fastboot block codes
---
 drivers/fastboot/Kconfig    |  4 +--
 drivers/fastboot/fb_block.c | 82 +++++++++++++++++++++++++++++++++++++++++----
 include/fb_block.h          | 22 ++++++++++++
 3 files changed, 100 insertions(+), 8 deletions(-)

diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 9a5251d4b60..9099db33907 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -261,7 +261,7 @@ config FASTBOOT_FLASH_BLOCK_DEVICE_ID
 
 config FASTBOOT_GPT_NAME
 	string "Target name for updating GPT"
-	depends on FASTBOOT_FLASH_MMC && EFI_PARTITION
+	depends on (FASTBOOT_FLASH_MMC || FASTBOOT_FLASH_BLOCK) && EFI_PARTITION
 	default "gpt"
 	help
 	  The fastboot "flash" command supports writing the downloaded
@@ -274,7 +274,7 @@ config FASTBOOT_GPT_NAME
 
 config FASTBOOT_MBR_NAME
 	string "Target name for updating MBR"
-	depends on FASTBOOT_FLASH_MMC && DOS_PARTITION
+	depends on (FASTBOOT_FLASH_MMC || FASTBOOT_FLASH_BLOCK) && DOS_PARTITION
 	default "mbr"
 	help
 	  The fastboot "flash" command allows to write the downloaded image
diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index b9fbb81736d..54b16a18fbc 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -28,6 +28,13 @@
  */
 #define FASTBOOT_MAX_BLOCKS_WRITE 65536
 
+#define FB_BLOCK_INTERFACE \
+	CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK, \
+			  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)), (NULL))
+#define FB_BLOCK_DEVICE \
+	CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK, \
+			  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)), (-1))
+
 __weak lbaint_t fb_mmc_get_boot_offset(void)
 {
 	return 0;
@@ -130,12 +137,8 @@ int fastboot_block_get_part_info(const char *part_name,
 				 char *response)
 {
 	int ret;
-	const char *interface = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
-						  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)),
-						  (NULL));
-	const int device = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
-						     (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)),
-						     (-1));
+	const char *interface = FB_BLOCK_INTERFACE;
+	const int device = FB_BLOCK_DEVICE;
 
 	if (!part_name || !strcmp(part_name, "")) {
 		fastboot_fail("partition not given", response);
@@ -168,6 +171,50 @@ int fastboot_block_get_part_info(const char *part_name,
 	return ret;
 }
 
+int fastboot_block_get_table_dev(const char *interface, int default_dev,
+				 const char *part_name, const char *table_name,
+				 struct blk_desc **dev_desc, char *response)
+{
+	char dev_str[16];
+	const char *sep;
+	size_t len;
+
+	if (!strcmp(part_name, table_name)) {
+		len = 0;
+	} else {
+		sep = strchr(part_name, '#');
+		if (!sep || strcmp(sep + 1, table_name))
+			return 0;
+		len = sep - part_name;
+		if (!len || len >= sizeof(dev_str)) {
+			fastboot_fail("invalid device", response);
+			return -EINVAL;
+		}
+	}
+
+	if (!interface || !strcmp(interface, "")) {
+		fastboot_fail("block interface isn't provided", response);
+		return -EINVAL;
+	}
+
+	if (!len) {
+		*dev_desc = blk_get_dev(interface, default_dev);
+		if (!*dev_desc || (*dev_desc)->type == DEV_TYPE_UNKNOWN) {
+			fastboot_fail("no such device", response);
+			return -ENODEV;
+		}
+		return 1;
+	}
+
+	strlcpy(dev_str, part_name, len + 1);
+	if (blk_get_device_by_str(interface, dev_str, dev_desc) < 0) {
+		fastboot_fail("no such device", response);
+		return -ENODEV;
+	}
+
+	return 1;
+}
+
 void fastboot_block_raw_erase_disk(struct blk_desc *dev_desc, const char *disk_name,
 				   char *response)
 {
@@ -389,6 +436,29 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition part_info;
+	int __maybe_unused ret;
+
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+	ret = fastboot_block_get_table_dev(FB_BLOCK_INTERFACE, FB_BLOCK_DEVICE,
+					   part_name,
+					   CONFIG_VAL(FASTBOOT_GPT_NAME),
+					   &dev_desc, response);
+	if (ret > 0)
+		fastboot_block_flash_gpt(dev_desc, download_buffer, response);
+	if (ret)
+		return;
+#endif
+
+#if CONFIG_IS_ENABLED(DOS_PARTITION)
+	ret = fastboot_block_get_table_dev(FB_BLOCK_INTERFACE, FB_BLOCK_DEVICE,
+					   part_name,
+					   CONFIG_VAL(FASTBOOT_MBR_NAME),
+					   &dev_desc, response);
+	if (ret > 0)
+		fastboot_block_flash_mbr(dev_desc, download_buffer, response);
+	if (ret)
+		return;
+#endif
 
 	if (fastboot_block_get_part_info(part_name, &dev_desc, &part_info, response) < 0)
 		return;
diff --git a/include/fb_block.h b/include/fb_block.h
index 18d396f8cac..1d0cc0e6402 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -29,6 +29,28 @@ int fastboot_block_get_part_info(const char *part_name,
 				 struct disk_partition *part_info,
 				 char *response);
 
+/**
+ * fastboot_block_get_table_dev() - Look up the device for a partition table
+ *
+ * Checks whether @part_name names the partition table target @table_name,
+ * either as "<table>" for the default device or as "<dev>#<table>". The
+ * device is parsed by blk_get_device_by_str(), so it is a hex number with an
+ * optional ".<hwpart>" suffix, as elsewhere in the disk layer. An empty
+ * device, as in "#gpt", is rejected.
+ *
+ * @interface: Block interface name, e.g. "scsi"
+ * @default_dev: Device to use when @part_name has no device prefix
+ * @part_name: Name sent by the host
+ * @table_name: Partition table target name, e.g. "gpt"
+ * @dev_desc: Returns the block device
+ * @response: Pointer to fastboot response buffer, set on error
+ * Return: 1 if @part_name names @table_name and @dev_desc is set, 0 if it
+ *	does not name @table_name, -ve on error
+ */
+int fastboot_block_get_table_dev(const char *interface, int default_dev,
+				 const char *part_name, const char *table_name,
+				 struct blk_desc **dev_desc, char *response);
+
 /**
  * fastboot_block_raw_erase() - Erase raw block device partition
  *

-- 
2.34.1

