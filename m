Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68861606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 14:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d395rHnu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WlYamXYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C71KSafj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98386406BE;
	Tue, 22 Dec 2026 14:36:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z_Yy_FbKveAa; Tue, 22 Dec 2026 14:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE92F4068F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797950209;
	b=ejtnRQKCz4u1qFS6AIR+PtTpYy+DZztNHDraByQR4s/Lh6CqL/M9Nq/OqyHF80VQzhOH
	 +abhMkHZ0IeyBw29pBmH1zQpIJf7G4AYSkYkvaf7yu/kFbs6RIkj3Gq1i+sgI+ErmnZkT
	 3tObnnXotiYKr2xqFNM+XWFyjl/LD4KQV2sE0pGR4Msl87hJo05cT7W1385UrFGiSXZ1A
	 dxEomAAdNkNoVamqG6hIJElv2P5Lb6kDoUmPKfc1jMMdWDM3c/iXLuL8pFenOearPbqIa
	 w/Htm8BUb5yxE2ozJY6qlkSM/nYQjKpfcG13S491w324rbxUwKtMK64hyw++Liuv3nA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797950209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+jzsWQdWcZ9tgtn/boJziwcxZ37S/dViDgpcb0Or15A=;
	b=adssjPHNksgG6kIgjFpHI37TOSgfMAxMMAe3w8F2PyEjE+RCWM5G4+w9xv44E8xZT9+x
	 U4KTnQtmpYtsb3QBsAqUuddWLy7lsr3rG+nr95e49oNtW4413BnAjIdw9ZQZ2WmMsAvBw
	 nz7fG1Khd5pc1j8ErLCl+/UubaN1F3hD8uP3w7tdeGYa1azhZQoy0rcBuMOMCrXLQ4g/j
	 rBGhVCNumvnSql1NlTFMEDKFrqIpHoWocQslN2fIPOMdnPO7yEjuZ3oQOg3YqNM4ytF9Y
	 rPIZ+7rgS2MD8DMqKt/eWmM7El+R18RATPXgs/UUHqtl5iNu6be+8riDMkBX12pNHdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797950209;
	bh=+jzsWQdWcZ9tgtn/boJziwcxZ37S/dViDgpcb0Or15A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d395rHnuqYnaGtLUBb7rGvHMFiCBQ9VtK25xrgvCUqqEuKnKqzgPZC2nkROJePvRu
	 /9UEtvZKE3kI+fJu9ih0+6Wvqy96nEYPteBd+n7mz1WQ03hkwaIm1gJiPfreg8jf6J
	 rUsMsIOLKvNiYNgnp2TYuYnBw79A2gwKntLiy+7lMw6YkwB6FF5/FYoRTSECebFltw
	 56474Gh87LYaGHF6gju+k7Gv8w9I/wshu7Sf2xjQ1Y3eaPxaS1Fi6ITOUdTIX+bYNM
	 xMzHI3kTm2soS46KLNv1VdLnwIx5T82c/EuiPoGyJ3782UToZkE52FZIKohLakGWEr
	 OEFv/n6+j8T8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE92F4068F;
	Tue, 22 Dec 2026 14:36:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 54602F3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:36:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 461748084F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:36:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0zhGeZG6VIVd for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 14:36:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2526E80816
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=WlYamXYZ; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=C71KSafj
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2526E80816
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:36:45 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELXWL465035
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:36:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=+jzsWQdWcZ9tgtn/boJziwcxZ37S/dViDgpcb0Or15A=; b=Wl
 YamXYZnLA2HBoy1dhYcGS349l+hF2jQXKQ7emhnBqGGWxseJl+6JGR1wqNEoTveI
 aB6IF1A7Q/LksyPWDxALlB7r+y8LhU1TETevuywqtCP+3hB5O8rKoGowcVUuRxaB
 YwXkViRtOIQa7IfNQd3CzYZ4P2Njmes5Q47B3zMTL3qXBMQfezF0HnZhva8nz0t+
 7JtBnHMogdoQPF3aFcJHswB/FEYl46GqBTw27MftG25lYaxyPJlzOiS0JjZxjqN3
 9g+4T+9WY0R4mmXxb1F0VFel7jZZ0MzywjOZIUH4wtRDKr+PrgoWsmZGUeG0qv9Z
 uW5b1My7vall22khg36Q==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thkj0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:36:44 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b8f43cb3b6so12197347b3.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797950203; x=1798555003;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+jzsWQdWcZ9tgtn/boJziwcxZ37S/dViDgpcb0Or15A=;
 b=C71KSafjdrOdZS/7wFO7Vh/c6v2oAgbxpAz4OKOJeBhQ8WjiUShxVnJ0RJEW5Bf9a9
 Phf49SlIOg3k4i40TmOw6xnJk0jddceuORCOp3pMGvr0kDq264ju0RCy6iE1GntfMoe5
 Ee/7E/dg8i2wnxW2kHGE3QA4iknzSeE5hwraZnQiBvHfj2q61svSXy/oxBx22KuqKWjJ
 GTXF3zpd/4+nCMQhYnrbJ3khhqH8rJ/KyoewZNRtOg6EAcU7vilJHMzNvVLtlvouul78
 WUYmmJXad2KsKpMJbPOkdG+JIut2uczyo7mh8s93buxhYn8csCRbqhgdakj87dsOOgO7
 XPNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797950203; x=1798555003;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+jzsWQdWcZ9tgtn/boJziwcxZ37S/dViDgpcb0Or15A=;
 b=1SPQ8YTMm8sq1AWQVibDqsMDCf3imQZ3iFu+fuXYpYYuJg9oe45SOX4cqcniqTTiXW
 0mHDXp6r6HeUHD3LwVvUJhcLggpiK1iNh/RsHs7+EHHX9qk4PWby0+VveK38d8zq1tEt
 Nu9lh7/GZ2d5anUoYd8sVwgSuo3VxVT6ALj4423uxMXlv4cawG+QKvpn0qwELn6BXT6l
 HSgXDS9g4FMCTJWyJWXJDtFChpdiZLXqln+5dBvc10xISbqjWzLgDcBilPfWrCjL3YbK
 kBVlp4yjGM7UDkU5S8HKl+iliuguGrNmOBLLgvdRhSzHliCz4G6N+HEGBBdQDPx48L5n
 A37A==
X-Forwarded-Encrypted: i=1;
 AL+hErE+Y2aeFXnOkjMw75uXwYn4K8iQ5YNtAFLSHObB3GGhbrp5VsI5Ijv8DATX9WlLRmXUuvYOsns=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG0Xw2IAMbMl7KXL4pssuzvh4+LODfPqk9iLQP57uIP+zA6y4ed
 DP9SafQS8XIzn2LOZnI3Tk4UWwddeOGMNNgGOwXr0FH5sVMWvFTfzvoFi9D9vNN4ROtC+m52ivF
 2rUf/fy9gJw1Hte1545xSJkH9r5HMtgSu/2Ljg8RbsCKR6q6jYUjeLY3XNzp6z51XReaTpks=
X-Gm-Gg: AZFdTZeRNPlFhW5oZTwCaWbI8r2pNGN+GSQY8Dxpy0VAI8GGT3DTquM+GU2xofG19Zt
 aITdA1ZcV5aazbxtAbjAwbUM0k7v4HI7ibXpO+9VJQNTn86DQC5h4hfCLDlOuk7sJt72ZWhoO4c
 j2rF+w3bwofkZqw4wpBTT+9cP6w2lI4FAn4Ff5bs+FY1MxiXgTnrApxNrjRI5301DQk4C4PNO7p
 ZKRK0M5duCUjnunW4hP1PpLKD2OJh1csp2YKlOEZoa530YNtqmn2ftbQynXFCSCn4oMBYT9eSnZ
 mFvVt8jG3t1Fof2XJLxIb8SlBJwQi1chzRqcv9JDuWfN5EAYz91Cu+ZpbYq14p/mw4uGs5Sjp2P
 zYrLC8lDgCkLX9Exr2fdLFDIib0gbgwjZrDmqa/y1JygzTfM2CqfzXogfKpDKkNeQo1mC+pAFfd
 U+GLYmL9crCOy6NEQSGvtYnK//9Huld0SwZHkc+lztxw5h+mnIDlz26Vs=
X-Received: by 2002:a05:690c:30e:b0:8b8:ff36:194a with SMTP id
 00721157ae682-8b919237d08mr5776097b3.45.1797950203264; 
 Tue, 22 Dec 2026 06:36:43 -0800 (PST)
X-Received: by 2002:a05:690c:30e:b0:8b8:ff36:194a with SMTP id
 00721157ae682-8b919237d08mr5775947b3.45.1797950202478; 
 Tue, 22 Dec 2026 06:36:42 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm35760277b3.8.2026.12.22.06.36.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:36:41 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, trini@konsulko.com,
 casey.connolly@linaro.org, neil.armstrong@linaro.org,
 alice.guo@nxp.com, ye.li@nxp.com, ralph.siemsen@linaro.org,
 michael@amarulasolutions.com, boon.khai.ng@altera.com,
 patrice.chotard@foss.st.com, tien.fong.chee@altera.com,
 sean.anderson@linux.dev, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v7] spi: Add Qualcomm GENI QUPv3 SPI controller driver
In-Reply-To: <20261117-spi-v6-v7-1-8115894d8285@oss.qualcomm.com>
References: <20261117-spi-v6-v7-1-8115894d8285@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 09:36:40 -0500
Message-ID: <179795020065.41765.12153272663181800019@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX3jchBZfttj58
 va9otXUCgad0yKp83DI92wdBhVP75qbpzhgr6a21MXlxE0xygCWAiJ6tfZ6z3a4Ylxzwgs5ss40
 NaEfM6jd1nsXnciaAsM3j7rH3NIC2JQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfXzWpxS0+RZCEu
 PYquCOxCbLkm+MKjkcJ0len6+PaISce2EPZoSNDGbCgJyrHucD/qLV+RETm2gSJEVw6wDWyupox
 zjxmRLiosciyAlwx36c6svjptFdOgi0c0u78mQ0jqjRJGyst9ayCwVvgZTbYbNUJh+FQYgd0Xbi
 lllP9gT8oi/iTiDZXCEYGeAfBhLKKPBFyuS00JHAzIJ9p7y3h8St32U7OqVCm+mz6gA0Wjdgw4c
 k28DOd6IPCv45dY7mKLugbqWqVoaMFucIikCSWvj6HuxZYf4nCtWQLdh4sYgJXvtK1X9Y40ayAi
 rsTEfJo6rsjd5x3USLVzHjTeY3n6+I1TOfgw4Mm1rqT4pFDTu73ICbcmUJtoD8mteDfh1z0Qnzd
 YP78QnshYuSlqgOCxbFyxaL0fMNoCCNhv4YdjkbbmzGa0HfEyrEc+uvs+PrU3/2mYtZMVHOnmOM
 HDHO9P4leXhg1WHOr5Q==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8afc cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=O34HfebLq5IBNizMVCoA:9
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-GUID: 8pJhh1poTuYGBDZTMI8BDaZMSGbCE5T9
X-Proofpoint-ORIG-GUID: 8pJhh1poTuYGBDZTMI8BDaZMSGbCE5T9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220042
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

On Tue, Nov 17, 2026 at 09:18:02PM +0530, Vandhiadevan Karunamoorthy wrote:

[...]

> +	writel(txbuf ? len : 0, priv->base + SE_SPI_TX_TRANS_LEN);
> +	writel(rxbuf ? len : 0, priv->base + SE_SPI_RX_TRANS_LEN);

These registers count SPI words, not bytes (get_xfer_len_in_words in
Linux). claim_bus takes any wordlen, so with 16 or 32 bits this asks for
two or four times too much. Can you convert it here, or refuse anything
but 8 bits?

> +	/* SPI_TX_ONLY | SPI_RX_ONLY is not a valid opcode, use SPI_TX_RX instead */
> +	if (txbuf && rxbuf)
> +		cmd = SPI_TX_RX;

Is that right? Linux sends SPI_TX_ONLY | SPI_RX_ONLY (3) when there are
both buffers and never uses 7. Isn't 7 TX first and then RX? If so,
tpm2_tis_spi can't work here: it reads the wait state bit while it sends
the address.

[...]

> +	while (done < len) {

With len 0 this does nothing, but tpm2_tis_spi and others send a zero
length SPI_XFER_END just to release CS. CS then stays active after the
last FRAGMENTATION transfer. Can this send a CS deassert in that case?

[...]

> +	icc = of_icc_get(dev, "qup-memory");
> +	if (IS_ERR(icc))
> +		dev_err(dev, "qup-memory path failed: %ld\n", PTR_ERR(icc));

This looks up the path but never votes on it. Is an icc_set_bw missing,
like in ufs-qcom.c?
