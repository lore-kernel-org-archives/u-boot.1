Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7D4606A332
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NDBAkdnu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=USRJJkG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UX9vgDGz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CA45406DD;
	Mon,  7 Dec 2026 12:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LH7lvbprh9hi; Mon,  7 Dec 2026 12:03:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82BE5406D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644986;
	b=Y0zLHidSwQs6gRL1tmYNw20COS7Ms3idWTktdsSmfe2CWRwf5yYdqA7k5aJUYsfvrrba
	 C7vmxx32t7OHjzwcodhv9i/TFQh52iBJeq7+4Ez4epRKxA+qeXH20tXiBzx2OU0xqCFn4
	 5YIUsgnNC5j7OY9cJuWA3Lzniu72UanszICDuIQBi3n+zlJKfIOfW6SBu3rHm1nSOF66F
	 3UJI5A14fDl+ORySXt5qSskxlPHV2feVZfJJDF5sAZwvDFv1Gmg0tNsZINAajWM7jOzVa
	 8x9cVUo3jNKecjmXBse2IS0lK/qYLSe6EH6X7TazNx4bccigWieo/8O+REm6e6c0Hwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XvLlN/mzfvCX5gVdsa5Caed8c53dflIXGjaBHVfX4Zo=;
	b=SLtOSe+XWZS5hIl7P3Lmr1sZFebVBFovSv5XQJ0bWjC+RWvI6UNGyy0T9pGQTSMiw87q
	 WLv2M1wuCNn6/NPhcSEq62Bo/sTofoFyl+dBBdWH7LW4EWiyQTpJY3p/PVaLjf4W5UrWT
	 U6OE7rARzQnW2STMbMzb5q4VG8B+Xsk3NYYP0GNLXh2QTpeaEjDaT35mA7q1KyGkNArkG
	 IUNrnwAPaYz/+DwQ79i+fN6tHC4iwcw9a0wQB58YkYdjFl97NL7fwPERwALnuoOp4bC1x
	 v0zYROnB9KsoLfQXfOrPu859WO8KJ233WzWeeaxha75s92R/JEvizVLbJ6f0+WwVKhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796644986;
	bh=XvLlN/mzfvCX5gVdsa5Caed8c53dflIXGjaBHVfX4Zo=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NDBAkdnufM5hT6SW8KKMj3HDTyIIord7xD5Pla32j6ZNlwIvubga5WiRnkA0XypBJ
	 7wD4CZzwUqnhQ/cYav47N8HyAKYLoxzsWd7OSSWZoSwr0xX+q6IHIyeeCx7eEcIxQH
	 WRNfIeuszstJTfgQwh8yo/ox9iAgic6eWvCynmsDjvd/TLTzeVwRa1lGQuVIMb+m86
	 uqM1u73V5DVXjB7xT7ge3ONh8uPs6e+olP1pXjpUbtCgfxsM/fmivnlq5oxodvrOzh
	 boFFolzT5An+Kihi0RKofFvshlQ+lBEvIk3JsyUeQIxMZohzmZQhXs4a1y+Sl3gjZk
	 o4hhTv1jiWmOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82BE5406D6;
	Mon,  7 Dec 2026 12:03:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F4B4158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C52E80F3A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KZHt72fViV9p for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:03:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 576B580F38
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=USRJJkG1; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=UX9vgDGz
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 576B580F38
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:04 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7B7reL3530198
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:03:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=XvLlN/mzfvC
 X5gVdsa5Caed8c53dflIXGjaBHVfX4Zo=; b=USRJJkG1YPiu2wVCO4XzGtz+pfl
 USHC382CgH6yaAPC9FlWYmAopFdbbCmuhZ/96a7dKzJzJZRU0mBudMY6uEP+DTDV
 TAxJdafl6fc6n4PqLb0FX0NJ6FwaeTR7/fVSrdsLee5GAsQXzzm8juUFv1m4AMN/
 OA5P6wUeZZ6BbDzyM5UzaOJInh+ULa+/DQmLqPjEVn/m1ra/OX/3KcTfsFwVmMFc
 ji/uQTxlKP4YdLQPQ/03MFKX4flnzkxfgLEC6PL/VnXBy1Xt6hycRJ3ultCAKoxA
 fcALz/61VwO9lB5VU7Av39v68DiJ2DeTg0FZQTV3O4HHzyPwfn9TjV0Mc8Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh06m9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:03:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3875029077eso10157100eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796644982; x=1797249782;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XvLlN/mzfvCX5gVdsa5Caed8c53dflIXGjaBHVfX4Zo=;
 b=UX9vgDGzCj+4UZt/pp2F1TinRNBzsPMST/gzHlL6tpQRkHvsAp5onhjKC3HMe9Mzus
 58HYwdsth8M647Ikz9nxdEX+3OLFKLHgRwZbBpwJ1x2DgiJjSo2MriIxvhn5ikaTOvPs
 5QY2LnAW2d/uql6RVKUp6c1kbLDzxJ4elGCXXitlvzAWecgHAyRHbzXdm6WvEU8vqAeJ
 2PwCN9A7j9J9LtnAvq1V+wFMwsoL4qjlg+H5jsaF9a7D1qzT5b60oZdJg0YbkiYu+lxS
 4J09IeKXEbQA79g6+Y1FajElI9KyQj1r7bBma19kkZq8Y7S1D994d9g95FB2p8vAZ5oL
 5HAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796644982; x=1797249782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XvLlN/mzfvCX5gVdsa5Caed8c53dflIXGjaBHVfX4Zo=;
 b=Hhx3o3z6NJT4KV9HkKQ761FKFTic46mY2TgYj0vNpF2t4QaY3oNsjWYrErIYKXjS6y
 qwfV4NZuti3xGd4x+tGOeTLlqR7R+0aFXOrRvigKN9LNGb3qv9D/R3ifXzKRQoE42J1w
 VaC0BDITe9Ngge6IipJRPgKIjPcz4QVTPo6XTIJG4POs3WXcUFX04+8juuvddU8kDZ9U
 mveaDx3Y/oMwtwEKUEjKnMBenR1svI3/iWb6tM1a8DlKBujekWE3GJKPR+JQekN3slAG
 2AbkZDyqjYjsQyoTAwjerZbG7Q6HdEOkWvKMe4DyeofCaKa0g/l29UzCoYiicJvnx1bh
 pR0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGhpEFp4DOBGDMn4PiBbalJvmRUZcSnSYMq3W4RlXQwxW/5iW7ugU5jJtfyocBznC0Hzz3XdF0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHIwyytP94HWb30kRdC0aL901oQ/nrqIad8bXxUagaZKZfcmkcj
 +3vb6dlVyUaf98GuGfmAYeZbbzavItn7HLONuumilQ9k2oqhnU4bGOX8ROq1ohzFiDGmGhoFOmm
 TmzCzdGJj2vetYKb8Xk5W6axiIBJ0gLr1UHFuk/mnMLRyTe724/G3TREb70Q2roq7rWzZk8k=
X-Gm-Gg: AZFdTZd7zFSqgXQPQyMyRVBanMJmjJKcLVUcR+qWgEl8B4IhKVt4gwyEThtvKkjESze
 0G0M+HY01OgdHHbmBgJBLGZkFo5kAkxUgRVbYJpW6rbxtGqZ6xPTWPxgqMprHMqIDedTZb9veq6
 K3en2Q3Px3qx89O4neAFkAkoEQdYHjO3N00CCa0WbHzVjWZz+W4U/63bA4SkUedVUkJE00V5xNW
 HLC1XeaZsvzhKQwqPPdoZTvSW4f6nVXVf7OJlUorDzQF7C6b1rvC5CwLDhU7ZC3g6K5uFfvRppe
 9CvzWtJFY+ZZKsghmiUQmTuMyln8goTJ1x7/iirh2MD0Ovsd+IQxNbJGQDN81rZR3p+KJRyf23Q
 DeO3LwtuGQu9Rb7HQkBh9lCOTZ25tQCdPGVwrxngXLDjMRjJHSWLf+z66eXnaTcnnj/Ti5kgICf
 6uWCaMnPPGdbPBb2tojlW9xWFuDv447kW9h8BecXk3wS5x365KAjs7pZ4fGMD1HEUZuII=
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id
 5a478bee46e88-38752199bd4mr9710322eec.36.1796644981969; 
 Mon, 07 Dec 2026 04:03:01 -0800 (PST)
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id
 5a478bee46e88-38752199bd4mr9710293eec.36.1796644981448; 
 Mon, 07 Dec 2026 04:03:01 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.02.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:03:01 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 5/9] qcom: smem: ignore partition entries with unsupported
 host IDs
Date: Mon,  7 Dec 2026 17:32:22 +0530
Message-Id: <20261207120226.3658324-6-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: W6Q8LIeK3_Yo-aTwqmcxAdNX3Z5ZgQy5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfXznmnsorZS7ln
 hYnRj1Y89Dm25aW+nqq+khBfZE4pV28V8OP2nPVfwcfePCyJpYAPZvQp/2przt04uCm97ETzOpp
 8DEMf0A9qMPwze7rUCgfZxsbwZa4FRo=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16a077 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=LocVffI35S0ainJqWQMA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX8jqmFjcqZubs
 gUPXYST50FSe+xrxyqr3vY7yDJ3vao3n/6UylLmf6EwAFZ7fqmQtEBigaHu6bOgMwZ+x38AV2+K
 KHxnxx71QNqJAwZBaTGCAXed2rOO9MRMYSKEej4yQ6SdKyvZQ+IlBfxIAr28J3ZqVEymMAhITdL
 V7nov2RvUoKgbZ7ujuGPNzQ2y5RyQN3IaKQUw68db5AWu1FH2eCQ20KQGA5Nq6oLIQrwu9AeQW0
 UFwAaH7bc+qCnV4Q8eXQxv2MIZV+Z57VOCxp/y2rcmd5Ju8wQXEFzD8zPyQv4Tlp6xCwZ0O/tGe
 CkYmvZ8tTXOKrE7BAtpn4GhtifqUiiHeR3gkmCpWFSQAWwbFnH3UJ8jmYfO5vZrU65Z7ZWdJADD
 FA2gT4Y/tOd9+WtkKnoubcnmfDmpjUZNsfCVkogpgz9Fb4qtspU8FX8NO1+GRR32mJ3H5Vj0Nx6
 eGzDnpLQjEFyfLXe3Dg==
X-Proofpoint-ORIG-GUID: W6Q8LIeK3_Yo-aTwqmcxAdNX3Z5ZgQy5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037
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

Shikra and other newer Qualcomm SoCs report remote processor/host
IDs in SMEM's partition table that exceed SMEM_HOST_COUNT. The
current code treats such entries as an error and aborts partition
enumeration, preventing SMEM initialization from completing.

U-Boot does not use these remote partitions, as all current SMEM
consumers access items through QCOM_SMEM_HOST_ANY, which resolves to
the global partition. Supporting the larger host IDs by increasing
SMEM_HOST_COUNT would unnecessarily increase the size of the
statically allocated partitions[] array.

Skip partition entries with unsupported host IDs and continue
enumeration of the remaining entries.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index e20523e2cec..7a5a43e1274 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -936,9 +936,10 @@ qcom_smem_enumerate_partitions(struct qcom_smem *smem, u16 local_host)
 		else
 			continue;
 
+		/* Skip hosts we don't track; other entries may still be valid */
 		if (remote_host >= SMEM_HOST_COUNT) {
-			log_err("bad host %u\n", remote_host);
-			return -EINVAL;
+			log_debug("skipping out-of-range host %u\n", remote_host);
+			continue;
 		}
 
 		if (smem->partitions[remote_host].virt_base) {
-- 
2.34.1

