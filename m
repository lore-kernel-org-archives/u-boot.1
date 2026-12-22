Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FBB606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 13:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BtBf/O5s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9BPfCf1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e1kQRCfE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27B2F80AD5;
	Tue, 22 Dec 2026 13:34:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hi9p2mbQL6nF; Tue, 22 Dec 2026 13:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 84B9880DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797946447;
	b=YOJ/P/IFIfMm8XHinyw4WqCpQeMu032j9bLNHWQdL6xLbEb5VUa67s5W1ypXBcZMA/Ph
	 3cx5hJYCY11mW4/I8FuOIhw527FgWMPwrhWmxWCX0QfS5Cqk4qQYyZi3ws+CX7MsFF1u3
	 QXw+I5qWxj4YomXhlzpxM+ym4oggKWqMefMD/gRfsfnokae3DU1QuYW9sfoG80dgp5ElF
	 w/zCi4bY9655gQIt6sH6pvijed83Yk+Q/TTPO55PIhKAgaVOWy9xx453D1D+QnnLg2T1c
	 /6pcz99e5jCdClO2jh5MV9FguusndyKmgARNi16yrODeTHKrFCxPbMk16Caz4saF9Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797946447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W62/66UDOn7h1xr6G379VLLA7kAlLnDHjvZEoQcE5K0=;
	b=JhN5pYmUUAAAmrOFz1ic2KsAgodbnZriPD6e784a+EJCQf97QcUgVp7bC8tughpGB4q0
	 K+grdrRbDnQj2la6rDE3b0bAwp18CPzLpKxoISV9njiC21Mh4dZvGUiOiGWHikqvjAgKZ
	 8LmfNhTzhW7gBM2D/syEBkrS5JJmf79XKv25BtOfW4EFjzWmfUa9b+TKW0W2O5640farb
	 LyZ7k4YF+p22N/FLelbSAS8VELv0dGRalWgs1MQdbEUONeHqDQ/Qsn/cHOzHs4DYH2v1V
	 qZH7TyjEypIRQpEDtI7c5OoGZm8MN3ZfD5EJ3/Md59eqVlIYzgF4u7A+58b8lYE5WMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797946447;
	bh=W62/66UDOn7h1xr6G379VLLA7kAlLnDHjvZEoQcE5K0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BtBf/O5sZiydSF4yyCK8vh+19bi1JlQvIL8GTk4/OuLUxtxBIOiQOTvotWUpGumDE
	 86cx9hBA7stIoTwIsSawz2+cULGgh5Voz55I5+aJdwctXCNGpUi0Zg+BFW9Efh+LhL
	 WXofDeJiAbGZdqLQZmp/DcMPdbERQulLrvqZ9l2PZdXb6OCYJfk5Dojrl3Yfn5VRtI
	 YJ3rOWMB42MyGQdm0fs1Y0zTBEoDs02C5fIgBacKCmbyfIRyySX0qopP/EElxwkzKH
	 NVm2xGRlcWcUSEwqX0Dlu5qr71PXEQgB3w6B1xOa5+QtLRMCmFHiTBK6Siol5T+ujz
	 HfhqrCfsZRtmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84B9880DCA;
	Tue, 22 Dec 2026 13:34:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 083A81A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:34:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EE3DC606A8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6m0mEF0XJeb for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 13:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 583FA608A3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=U9BPfCf1; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=e1kQRCfE
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 583FA608A3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:34:02 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMDXjKc2772850
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=W62/66UDOn7h1xr6G379VLLA7kAlLnDHjvZEoQcE5K0=; b=U9
 BPfCf17zC0Ipcs7jU5J0+0J3gyK5Edm88FjWEBfKvHc69eFnpcPv82+Mz6cHHxau
 mtWyMavlZQ6gX8wBujuOihTjMeBXwW4+gYmJMZ/hi5KA5kuQfioTSRMaBKjajv6F
 Ezc5ImCqGB4eHHKd/at11EdtxMVA2ok+vaiAeRmG2SMF13a+R/Usg3Rzc6PapiVF
 Pbsq/SabpezCbsveBv1K/bNqkBf8HFFqkSf9VVkmY2P+1Lhu0i6LeqjOmwFc1ebG
 cfrBGY/ZTaLLIUKLqnKVbpioSvqrGXY6cbzrWGnVHOcumiUeKu9vg0nJ6gIH9L6+
 msyixDc3q2E11wRdCL1A==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40t6e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:34:01 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b8f5e7437bso11457297b3.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 05:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797946441; x=1798551241;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=W62/66UDOn7h1xr6G379VLLA7kAlLnDHjvZEoQcE5K0=;
 b=e1kQRCfEPtDw+FSkdAoPY+6xVKSWbi9JfUe1VlHAwScBZVxa7V1R3TOvxeJTxuGiti
 X7a9+mFHj8FOWor4UC0EQ7sic2IqzvuBO5zXsd+Tl4xoNtVVDpDpwjVrWCpB6+Ay+ByY
 FzL2BKvOkJ+O2gEPolCFxus0oLQc+QhPBHE3Yvezd3Xp8HcY8BVAwv0ckUBzywaHjX3i
 /5sE0pibbuomFZU38JSDXrsWMGBeuTY8mWBugWmuev6Fiy1hAWOvW3clFG4MdBXzTi/o
 1jdlCYxMVx3jQT08uf+7GDwq0B4OIB3CSW9Yk2WEyp26lsKFxWaGsEQpW9NNt/P4iG/A
 LNJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797946441; x=1798551241;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W62/66UDOn7h1xr6G379VLLA7kAlLnDHjvZEoQcE5K0=;
 b=r2bww0Y2pVUqtghnk0PDtqL+7Vgzik4aTuc1tin8Geyu8fRkNE7ufTDurOgSVpwfhz
 IW1D6LDUEyRhmMQo8lfFciv7SgTAvDv0MjOVP/NGmvv5kU/53sXNQTW9j1tYcvvmeWpt
 pya/UeVyp36vn+meEDzgphD9hQjvrYF605jBVhJHOFeEQOj8E8KhmeF9CrCxQhk9vOWn
 2P8ce4GEnm2e7ZfjL21UaLLIgTe8YfqUvD9eg+faXJ/eG5tyjeL7QJj9qbiy/EF0gPCW
 pyvZzJ0uEfyXH1Nk4u4LFn9o1iYbEO5yIL9lSHIuKNYh5l/VPPaDwVBaalAvgqHTb6e2
 uQdg==
X-Forwarded-Encrypted: i=1;
 AL+hErGL7h659KTWWt/dUueBs0+OFhwEWecbRfJHv9y30gxY6Jzevuh24xCrlr+qw8uFg4/5GOY9QwA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uElfXUEs8oZqaVaDz3/ukAlBqUg3iRZRb8Szu8Iq4IxJP0Mddwr
 ImhB1EDylx1Gb+coP+RVsZQMVm6UhIr3xAQrtNQUCap25pdNtxaxJd1JbHlLWu3wZg1sflT/jkx
 0K/CbFXi1B1I38gW2MhylKauKf2hApxTe6KyRa3duZfHhiMrr7nshgPDwZ8tvkHYwe4F4bjY=
X-Gm-Gg: AZFdTZdTPd3jKUJC+HPNm1O2gkXUqFZ7o70LBU+ydaGGrsDpk/2tvieGy438KwVpXdg
 aRuTl7g/6Bm/wb0cI/mfgJnWVxNmmn8BUPdkxoXwRRhDzZGwZqoCSlErd3BFaoCP94nEI3jDkDn
 Z2abS1pQexPXrWQ3iuSU51puAXYJPzyV0m7lndDPwrwuk1GOVjVzC+9K4Vo6+08e2Q14B1c4Doz
 /sO+sA6RD7LSbb7qsKJeuENyIfTQUUT86r7vdT3K6nY/kC3hlWmhOczR5qkQq5GtcbpGVZsquA0
 30K0m6RlZgnuTahchmM33QGDaDrNE717CQvaH2/OufuTD4v8D7HCZygn6XwluESZhYvwaeXaXJk
 VXxPZE5KV0THMC72j3Cxn+NaveU4WcMt3u9qngvbmZ+BoWc0CMgo8gpvCMe1cnDht5RZAN3GHG4
 XhSDmYFCuh2JVPjgohrmjRouJO0HSx93ra8FD5/q0ymQsbfZ4gQpGsqnM=
X-Received: by 2002:a05:690c:c159:b0:8b5:240a:1b12 with SMTP id
 00721157ae682-8b919322d98mr4414827b3.22.1797946440536; 
 Tue, 22 Dec 2026 05:34:00 -0800 (PST)
X-Received: by 2002:a05:690c:c159:b0:8b5:240a:1b12 with SMTP id
 00721157ae682-8b919322d98mr4414607b3.22.1797946439956; 
 Tue, 22 Dec 2026 05:33:59 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8eca28c3fsm40958847b3.39.2026.12.22.05.33.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:33:59 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Deepak G <deepak.g10@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>,
 Casey Connolly <casey.connolly@linaro.org>, Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] interconnect: qcom: Add SA8775P driver
In-Reply-To: <20261103-lemans-ethernet-v1-1-cb7c648e5c78@oss.qualcomm.com>
References: <20261103-lemans-ethernet-v1-1-cb7c648e5c78@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 08:33:58 -0500
Message-ID: <179794643819.1908.2197864007564513985@oss.qualcomm.com>
X-Proofpoint-GUID: uXRxaytdxHJxUVaj6EGZjAFmt7Rp3g9W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX10aDKoL3K28V
 JPAmv9eghO1f23kj5rlFVJK4E1ivAOw7jjlZC9eRXnrn/V8sDYYKc6tsj5RbepAOZ5Y3h3Bjms6
 OFlAylw7sLHs0imQBkj9M8DsLQxtIU28sc51D8MscSMChwktlWjl7duDEpokis9/kRNtEQFUA9T
 UHqTd6P3/NBT+8cGIoCzzEt6qKAbQxRV5wxph2fLsNlsPAwGVbQjEYbDq2Hu2TUfyCsRRpBDc9s
 82f4GIq2GlRyufGjZQ512CetNmxHmTWG/8ENE6Wmp8nh55blkl3Zq+TZt/9w2G3X0CgAWP40rkY
 VyccAr8QPmB9kIrov1lEaMqHMXBPvFUN6zImm/UV4+3HuMABFM23ndGOTc/ye3Ieu3TL2M4y/wG
 kuWXkJbadxyzGmpaYw9Yj22oY8x60R76I501yt7MgrdTttLzzBEsj1LgmZzUH7YCF/Zkz6/VsiF
 bJdKwtEvnjTTGTTvVpw==
X-Proofpoint-ORIG-GUID: uXRxaytdxHJxUVaj6EGZjAFmt7Rp3g9W
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a7c49 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=G3oJ8AeRySTCSep73SUA:9
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX1lx+mdTauZLk
 bFSRzEhe1BrpT6AcbWsdeiIec/klkpzDnrmj+1lSIgAhBFrv/IcnI2xdC+HYP0YoI5Hvy25Avh0
 ixzOP5fM/e8NkACnqCX9L2xvT2lwAVM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Tue, Nov 03, 2026 at 04:10:54PM +0530, Deepak G wrote:

[...]

> +static struct qcom_icc_node * const aggre1_noc_nodes[] = {
> +	[SA8775P_MASTER_QUP_3] = &qxm_qup3,
> +	[SA8775P_MASTER_EMAC] = &xm_emac_0,
> +	[SA8775P_MASTER_EMAC_1] = &xm_emac_1,
> +	[SA8775P_MASTER_SDC] = &xm_sdc1,
> +	[SA8775P_MASTER_UFS_MEM] = &xm_ufs_mem,
> +	[SA8775P_MASTER_USB2] = &xm_usb2_2,
> +	[SA8775P_MASTER_USB3_0] = &xm_usb3_0,

This got applied with the indexing problem Vandhiadevan reported still in
it. qcom_icc_xlate() uses the DT cell, MASTER_USB3_0 is 6 there, but this
entry is at 65 and slot 6 is NULL. The same goes for the EMAC and SDC
masters, so the first driver that asks for one of those paths crashes.
