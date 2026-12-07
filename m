Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9397D606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wvVta8TG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A5ydSNON;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2DWESap
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69E058111D;
	Mon,  7 Dec 2026 12:03:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jtedFZBfuLK9; Mon,  7 Dec 2026 12:03:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70254810D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796645006;
	b=UAKHjaVfYIMf3hHg/0BcolSMHfzFNE7OUcxVWXO/+7FBdeHXh0dFNcsM0swDw36NNrwI
	 u7hQhd419UAdNO/eTbqDKhrigoNfTzrPQSf/ZL81ccc5K3K4jsnj8D3ops5skWEJ6Yv76
	 gxSBLcmq/lORtRjhwJMeRjcDYR4vBVOv9vRaVjrvwWynXzpkp8vPAA6aY9ZqHHnJAsqtt
	 csSIDuaPygk7XF/yYlktMAXsqyOaoendMggn18D+6z2ax5hvMFz4xueZPgnot9NhQbydh
	 1nssfgqGBiPltBBVrj+Sm5LbJhNhjMtivDNK8kjfkwg+2shJox9VGTbS1NWDNI6pCkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796645006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qfOmUCGqWRJf/tEmf4Om12uAKb2xWs9G7Fdkl/14vMw=;
	b=EZ4p94Epzj8i+JturXvum/hc5FycQh+UtbtFlOA8YKPkewIPfafP8SLcNUBaNBUxrJLM
	 M6GrqH4kERSheivYaEAex4AsUe5RJRzCCUT9Ha3FUECDATFYUrTnmMzKPaRKoJCHv3Kwx
	 H1faCrr/HHg4jiMeBJdE5N4b/Q1qPNsA22F3WkA29Z06gqHeX/1F4QazVYd+3yJ9RMTO8
	 /r7y4nSEXOobShbz6XBMKDcZdrGodECe5xPt55MzvHZN6RQO9q9jvl+cmFvZQtDPKOGb2
	 PqPsf6DpSPuYY43M8BSamkveqH93UdJxZV090OWcs+8ct7yO/ZR7fcKjGHfL53cCNCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796645006;
	bh=qfOmUCGqWRJf/tEmf4Om12uAKb2xWs9G7Fdkl/14vMw=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wvVta8TGiCy1lTw6bylOxzCOxaOviamnL5C9Ccye+jUR/S803FY25zhWKKJqsMI7g
	 cnRzjuWPw7LOJOJdieRAKZS/EoxoC3DXA30AWuF0s0DtdSI419CrVf/lBeBePWCj6I
	 ako9GKwsJECDJALxz0YGbkrzg6bd7xJ/GKWfzOYpiBePBVRLY10BUAATwSGNWUC7jm
	 x39tseEDOLKIvFfBLoWWJNQFDmsM0pzM0grSTbGdXvvNsmQ4TDrVwvYzlj5Cxy6e0Q
	 q8drIKy5cQS9Ou8hmCBqrCqZy44gmW10mw0hdLXX6++Snr0Pc0qvcWGJfnzEQ+601V
	 CZ21qH1PiZBqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70254810D8;
	Mon,  7 Dec 2026 12:03:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 69C6E36A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5B8D3606AE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JWCd9e4jBTmG for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C9B7605EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=A5ydSNON; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Y2DWESap
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7C9B7605EF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:24 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AsIlL2889346
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=qfOmUCGqWRJ
 f/tEmf4Om12uAKb2xWs9G7Fdkl/14vMw=; b=A5ydSNON7jI5+Icc/ekOLTef+9S
 6qwzusr/KhkJBERm8/an6XsboTKAckd76B9VozCCbm0Ydy6QzUgYsPdQ1dip4a+T
 I9NVClg2Lhw3/pB/DpoLRyLaWpVimdAB5TV4Tx9W6nJ4h5yGrkFjeLBRLIonTgwj
 wUdI2kq6SzfarfNoGx7iRid+1HjyxoMwy6obsVTsDUONKpWCwD8/WBPpy/Kd+8Er
 bn5NvRdHgS0CJWKggZN4fNcR1OyHCDQDbeXCbgHj+M0G+5ngPmEnXh6ODxsSc+/j
 FbPDrvKbu/2XqwLrbadA54eChBaCBdduGc0PA8FVuxSfJswWsbyOKwADjIA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf407c8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:03:23 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33713e5e6daso5278631eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796645003; x=1797249803;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qfOmUCGqWRJf/tEmf4Om12uAKb2xWs9G7Fdkl/14vMw=;
 b=Y2DWESapEA/94F3jAgs0cuqoTu6s0767QUVopPhN7uFaQIIbM0qMhUUdEqbLpbtJ0W
 NHvlB5GMvkShNSM1wMUyVXnEmYvV+fnzNiEOW9eVXLbcHFdXuUnE6jgdAjllQ3ZJ1LZQ
 sYy70TwZt7VU6vA0X8n8mD8y1FNbk2J3yl9lLtkeS52SYmfPxyLqv6R/4U0NuD7MnUW8
 JF0eOhlS7mSFDAupx+dS/f/Mm8PxEoI1jkCIDQ5+7aHqCKr0pD8OGPVvqF4Q65A5OY9u
 pzJJyp12icPc8HZUfANLJ59NFBwfi501G0IGTafSpNL0CDE6enR/YBh4LL4k8tePVs/o
 +nvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796645003; x=1797249803;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qfOmUCGqWRJf/tEmf4Om12uAKb2xWs9G7Fdkl/14vMw=;
 b=htj5GGkyDCw6WVYHpWX29JrT09tnLlPXxdgeI/lHkFalwk78I6YJvOlU6SL11ftnwF
 pTXCj0JyEKSKiW81yzp16RzwwGaSPEZJuRMNAyCM/eMrGf7rOh6pKU8qj3r1z55xMcla
 bBJ1bFtY38Ctiq0hYOzFxpURv5pAJMDQFjXn3qGgrRSsWA0h86cE+t+yg9vMqw400N+t
 Md8wtcYgSgUkzkHHiA0ElJwMhWSaTBTieZcmnh5r/avu+adfTdn7Z3gxcr7HyagW0r03
 g8BpjcimP23+JXHGnUOwQvay41R51lpFVTV8iObEjUi8PadAN1qZ4SisGFOki58IyIvD
 4bmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFbWHI4ZTcCfYaZ+0tzaKpnC3McFV0PtZd6y6pSuYCfbyJ37Y3RAHG9856T6Ri5DVZh2E6wkXI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uENFNBCaa3HPXwHNMONy7SDgC3tBsqdS/s1ZKVzW/N+7fMZ5Okl
 dmDEC8N8ge3FQePqRUNnWoBY7sixaX2p4aSZYM/izlYXjs8jWdYPdr/j5WLgY+Uj6Lv0+lMbojx
 NSK0Tb7+agm2zY202IDY2vkMzANeIrfe1DxNRCW4ddsyLHd0xov8SY+21PFbfcR76PVJtaYQ=
X-Gm-Gg: AZFdTZemR/uxoMpRfJo0muzVQtm81v5MUidV7N7u3xryV51kZ+ggllV5MnaqXWc99IY
 JbW2GN3C8bcklkBwwGC/61hvMeDbPdAa7Gg3NBZ60AsF75rsMyjEDjg8ayX4Lta0DVW07Qg4ihJ
 k2EEDGJ5R5ZS7gqh2V/3x2PpIP/kpd5+dapzaIpI1YtV+stX7DUVEVyzbpaEY4H2dFJPE18LHC7
 4eRPyk6hz9U/P5L0ghfpfom4unG8csxW+G4qEwHlFH2Vv5YbcWbMLe1ZTVv3hW5EnOq5Y1fU62b
 K36KrAWYDomL/2SGE+ZK0ji7Mzy1jylQ2mwNaPId9qGMwPhzL92nOAvh731t98czjatEe71ROeW
 TBJQX0sN3Gv1BgNNs6LOSq10Ck34Zigm/mu8+Xb6zzqjsbp0VwDhcT3aZ+BB5LfqOQxlKiZiX76
 HFVXwKjK7lKxml9rBAP0u/5RMv07FTb7mAyLazQBa0xK1oPyozetufChnxoebnhL2nAP4=
X-Received: by 2002:a05:693c:6202:b0:387:3248:15b9 with SMTP id
 5a478bee46e88-38752208de4mr9890591eec.36.1796645002055; 
 Mon, 07 Dec 2026 04:03:22 -0800 (PST)
X-Received: by 2002:a05:693c:6202:b0:387:3248:15b9 with SMTP id
 5a478bee46e88-38752208de4mr9890551eec.36.1796645001454; 
 Mon, 07 Dec 2026 04:03:21 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.03.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:03:20 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 9/9] configs: add shikra defconfig,
 MAINTAINERS and doc for IQS board
Date: Mon,  7 Dec 2026 17:32:26 +0530
Message-Id: <20261207120226.3658324-10-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: GNdvrG1lqRgMKDoZhPSBO6ONsVHQERI7
X-Proofpoint-GUID: GNdvrG1lqRgMKDoZhPSBO6ONsVHQERI7
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16a08b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=89TKq-WogshHRaIy_BAA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX12ZS3FWF+LBJ
 7Cls8TSzc3o9LAvH4MoQjDyzuHDm3On7SKTKyI89fchHkdq8Lv6aJKbpGy4eEqbANzGtWIY0I0g
 Kz0icniuUWhxbqZxZNk7fUIieiU/KKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfXxBlOJxBrK/EC
 VHjiUXH0FRmOXkNYZZbBlZFy28Usk1QCyhw4jKqjHTXHCh4OK3Mn04k6YISluoEtTKo1LzxkXbg
 /MAvDIGzqh4xnl0RDcx8n3ZjLENnMWQw6ik7kF60qAQiz/Oka6qnDYvgZLCF59ruzwkmLluuQ3v
 j1cuNj4Ieg/wD4FyvnV0SJ/ajq4kf0NLw5QtjM+4imBaOLVjfrNC//OdtYb+8NswX/zCT6gBqhA
 xqX3QQPWtpAFP0p+zQeMKnL1VOYkh6z9NXHbtLhxO6T89xG0FJ1lTqgGx2un3mRfN1e+dPSnybs
 lbZg3qZvV/TnUTIpn8sA67aL/wI09uQt+Da28Bt12t1is0pIn6lzQafek7IV8ZS9vnSl9ZXbdp9
 r4mUtJX9QYxwxy6ahcBWkJAcqTYxtDsomUTnPO4/NYMxD+AJ4E7qD7L2sUazo/DChIUxRCbKbpl
 +tkBh/Je4TGxrHjrbrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070037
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

Introduce a defconfig for Shikra IQS board, add the corresponding
MAINTAINERS entry, and document the board in dragonwing.rst, folded
into a single patch per review feedback.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 board/qualcomm/MAINTAINERS        |  5 +++++
 configs/qcom_shikra_iqs_defconfig | 30 ++++++++++++++++++++++++++++++
 doc/board/qualcomm/dragonwing.rst | 16 ++++++++++++----
 3 files changed, 47 insertions(+), 4 deletions(-)
 create mode 100644 configs/qcom_shikra_iqs_defconfig

diff --git a/board/qualcomm/MAINTAINERS b/board/qualcomm/MAINTAINERS
index 3767a2a7949..f8cd20ee60a 100644
--- a/board/qualcomm/MAINTAINERS
+++ b/board/qualcomm/MAINTAINERS
@@ -6,6 +6,11 @@ M:	Aswin Murugan <aswin.murugan@oss.qualcomm.com>
 S:	Maintained
 N:	qcs615
 
+QUALCOMM DRAGONWING SHIKRA
+M:	Aswin Murugan <aswin.murugan@oss.qualcomm.com>
+S:	Maintained
+N:	shikra
+
 # RB3 Gen 2 and similar boards
 QUALCOMM DRAGONWING QCS6490
 M:	Casey Connolly <casey.connolly@linaro.org>
diff --git a/configs/qcom_shikra_iqs_defconfig b/configs/qcom_shikra_iqs_defconfig
new file mode 100644
index 00000000000..d3900e861ac
--- /dev/null
+++ b/configs/qcom_shikra_iqs_defconfig
@@ -0,0 +1,30 @@
+# Configuration for building U-Boot in Shikra IQS EVK
+
+#include "qcom_defconfig"
+#include "board/qualcomm/exit-gunyah.config"
+#include "board/qualcomm/tfa-optee.config"
+
+# Otherwise buildman thinks this isn't an ARM platform
+CONFIG_ARM=y
+
+CONFIG_DEFAULT_DEVICE_TREE="qcom/shikra-iqs-evk"
+
+# Address where U-Boot will be loaded on this board
+CONFIG_TEXT_BASE=0x9f400000
+CONFIG_QCOM_GENERATE_MBN=y
+
+CONFIG_FASTBOOT_BUF_ADDR=0xc5000000
+
+# Shikra has eMMC only, not UFS/SCSI - override qcom_defconfig settings
+CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME="mmc"
+CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID=0
+
+# CONFIG_SCSI is not set
+
+# Environment stored in eMMC logfs partition
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_MMC_USE_SW_PARTITION=y
+CONFIG_ENV_MMC_SW_PARTITION="logfs"
+CONFIG_ENV_OFFSET=0x0
+CONFIG_ENV_SIZE=0x4000
+
diff --git a/doc/board/qualcomm/dragonwing.rst b/doc/board/qualcomm/dragonwing.rst
index 42828842da5..171600b8db9 100644
--- a/doc/board/qualcomm/dragonwing.rst
+++ b/doc/board/qualcomm/dragonwing.rst
@@ -6,12 +6,14 @@ Qualcomm DragonWing
 
 Qualcomm DragonWing boards are industrial-grade platforms targeting factory
 and edge applications. They span multiple product families, including
-IQ6, IQ8, IQ9, and Q8, which are based on Qualcomm QCS615, QCS8300 (Monaco),
-QCS9100, and QCS8550 series SoCs respectively
+IQ2, IQ6, IQ8, IQ9, and Q8, which are based on Qualcomm Shikra, QCS615,
+QCS8300 (Monaco), QCS9100, and QCS8550 series SoCs respectively
 
-More information can be found on the `Qualcomm's IQ6 product page`_,
-`Qualcomm's IQ8 product page`_, `Qualcomm's IQ9 product page`_ and `Qualcomm's Q8 product page`_.
+More information can be found on the `Qualcomm's IQ2 product page`_,
+`Qualcomm's IQ6 product page`_, `Qualcomm's IQ8 product page`_,
+`Qualcomm's IQ9 product page`_ and `Qualcomm's Q8 product page`_.
 
+.. _Qualcomm's IQ2 product page: https://www.qualcomm.com/internet-of-things/products/iq2-series/iq-2390
 .. _Qualcomm's IQ6 product page: https://docs.qualcomm.com/bundle/publicresource/87-83838-1_REV_A_Qualcomm_IQ6_Series_Product_Brief.pdf
 .. _Qualcomm's IQ8 product page: https://docs.qualcomm.com/bundle/publicresource/87-83839-1_REV_A_Qualcomm_IQ8_Series_Product_Brief________.pdf
 .. _Qualcomm's IQ9 product page: https://docs.qualcomm.com/bundle/publicresource/87-83840-1_REV_A_Qualcomm_IQ9_Series_Product_Brief.pdf
@@ -36,6 +38,12 @@ Configure the build for desired platform. This command creates the required
 configuration files in the .output directory. Following gives command for each
 platform (choose based on your platform):
 
+Generate the default configuration for the IQ-2 platform:
+
+.. code-block:: bash
+
+  $ make O=.output qcom_shikra_iqs_defconfig
+
 Generate the default configuration for the IQ-615 platform:
 
 .. code-block:: bash
-- 
2.34.1

