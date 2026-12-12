Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2641E606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 02:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KE+RoL7m;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqGIuA4k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNP+L6gp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B266160B7B;
	Sat, 12 Dec 2026 02:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c1wN89F_lf2C; Sat, 12 Dec 2026 02:58:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7435060709
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797044337;
	b=SdVG0BtAxD4R7dZjcY3jeu9XdBDKnp6AXqlhkim9Z8Xn1FG+VWmV9r2S1+aUQdXdLler
	 YFxRHktC3FOK2nH0N8u2o22Q6QAkjRSATh4p2Yr3Zj//qcuONW8+9YWSHCgtyFH1v79e+
	 E5K+tPsBXyxJ1wyDMDhBfZE/h49A/d9A/w2h2ehJb2/pNnfFYp5owsMLwWrDXmtLSUeVB
	 YluOBPMpHfkfqAAJpTobC2DtwwseL4vGXpOBUhGzmPri2XUjKCWWM3phWVu630Up5JRyn
	 +8uWtNWMAiLVo7M2bve04J/JEHzI+VR6Sbw2yB+HTq/7usqaPOcDvtzrLkCD8QkBkPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797044337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NtpqaeCsjLCc54A8H6WZN17LTaxXZR1JN7ExV1SIkZw=;
	b=UHl7MUMyACKljsorCBKwuTcUrA5B/G8ps6js3ZeVu5/iCW+vgomSoauO/jiO0CzWkcvF
	 KVUr48MjZVlFV/75ixMj9zsuKUddSgGh10AJvXL0+BUQ0aH5XW4NOeaj9d+oVEfyuUfsC
	 Q0GDIEfzQ0o+wzMrMRwKdyrZvjNx9QLmByGygCWwMG5ADetVQq+WqTytLTQ7pHd1739NC
	 77pbstLsBmttaukVhzhM4nsLUkCjFR3xPOHbT7aTYeMa0WGEbzFUTXyxP+EV5qveAbaRo
	 zX+qLbAfm3rzEXcgyEsbFcbI5X7gc/BBpwV2vRIHGEtNCHjc61WaN9DQaTd+ZaiP0TQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797044337;
	bh=NtpqaeCsjLCc54A8H6WZN17LTaxXZR1JN7ExV1SIkZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KE+RoL7mtsvgmdFDf6VYMO2nebkS7Ga9/CcrpccF4LNH+guMCpgjODVTRDu6qS07P
	 b5TPDVTPND8/oSAvD6NM8VB3MB96eNHWrjuzAY7drSkJ6YA4Afp6QLugACG66O1C8c
	 4x8o0QeWcee21epRfjI6u9DPriovDLsg/J3PqBGmFg9SSE1x7hZg5m4xmuUkittwBH
	 TtzWhsilMjv5XlmgNBR4r6bK4mO2Nxg5FxuvQ+5c3MIZaTR92jIuY8FK4Q4pbRX0ch
	 sFe1Kbw1DapM4pVfN0N0tpJieqFeJNX7SpSOxOgSQf0kOnTLywjjaQR8xn3WJpOK8j
	 ODnVLMYRQDb8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7435060709;
	Sat, 12 Dec 2026 02:58:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CC67372
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3ECD640139
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PLQ6pXTx5Bm8 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 02:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EB9DB4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=lqGIuA4k; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GNP+L6gp
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EB9DB4007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:51 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC1STWs502710
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=NtpqaeCsjLC
 c54A8H6WZN17LTaxXZR1JN7ExV1SIkZw=; b=lqGIuA4k1ly9ty+srE6qhTe+2XU
 7FzTwvxSUu0CSb8JZccKUM9Ex8EwReWmrVk0Kvt6f6S78zLEw+AIzkwMQacjUpKl
 ySwdVA0MO8GoOXKuUn+R+OsxHgS4dMJlMTGXXc+awzjHuF/6jbs16MwzpLmOetuj
 t0Q7TeUL5qVnM2sVoMYe7D/6R8SR6zizaWd6SaJYHO5lrFrS+42BqDhnv5Pze4wO
 h4idnOidWew5zcQe7NEXfi3zABGOCJFphln3aJGxd7XLKTYdrErARP5qa+wUy3Wz
 1ckd5QuiszR29cpOKamOsFVfiOBDD6+Ihw6VaFtoIbMMgaQ2vbPYkLlyNvA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp099mhf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:51 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-375bac6bd21so1347802eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797044330; x=1797649130;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NtpqaeCsjLCc54A8H6WZN17LTaxXZR1JN7ExV1SIkZw=;
 b=GNP+L6gpehWSiQeLdVS0S4EAsJW1yFDvu/GEE/q9i6Akd5/Te13MyrnfPdLSkqWwWy
 IdZ2D4zpE91apIZ9lOgM+ejtVJrQ56lgNAPrmxt5GtTcQNfJgWUhVNqD9FQNoxumGhpX
 iHdQjwdynBGMJeU9jIzCA49z1PxM56W9tt3/OEYfbqQgUFhmfIYvfBlF0sLwEJ4zIS2Q
 heHIhtUFIo0Fta7ZiGCvhfO9fl06gM6FE9awLsU9gs1pXj46RqSR5/zcC50uIh6Av9dQ
 VNgvwchLP4w3sa/Qr5WpNS7NuBf6VBkooI8VhOUHXMjgUgErbIExUAP/QVhtcdnNiUHW
 wSJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797044330; x=1797649130;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NtpqaeCsjLCc54A8H6WZN17LTaxXZR1JN7ExV1SIkZw=;
 b=JmeoNIGxdBYS1FeK8fszRGvY6hQvr7caMkFY9ezwvXH1XzF/o01tsPvIwkuxVl93t9
 1/GHd5kFxtyjAj6QnZOTMmm81sW6Lj3bv0AywjxgZ4y1qwJCkf5/0bWvn8UDy2eWxW+7
 wqFkdiwVEaMi3mR2Np0OpLxUY9xOussmGX5zYl4YoXQKu24cCutPZzajUFQd2VWX/uwc
 CGBFDaXthxTri871fis2OvjkkB7DKOs2q7yBrTzj+bhIjrLsldx0tI+G5nf1a5ns572G
 UwfGfgHTZGlPKnKYjCcuGAHVpeXZSsGKpFcfb2tXyLLA24z8ScSo6c1UxudpXE45pf5C
 pcUQ==
X-Gm-Message-State: AB4q+uHBLc63a0S4AaBBxTcJAFTvLfgA+y5ER4mUBI1O5kgQdws1jW84
 RKKKnBs3ks2gZe1bOThNxv89lmBW+JKQbAqvs0N7O94011KX2fcae7sYKLIMz6m/GZgkn9wyapN
 4FEc8vY7vjOjRH6rYI2jpOf8FDwBjzEzBOVt3iq+lT0l21YCyNOrkHYJDQnIiFxyqG4HjXkhmwS
 1/Hi4=
X-Gm-Gg: AZFdTZeTP8mDCGHSe7GTjAN4zCyqb/Rt/AaMyDuvV+rGq2fl7fTmZhgRe+vR/KqBbuK
 tqm83yrhloJLzyLzBc0hEZoTduf3/OmQmwUXNnDa2XzSgR5nC/LKM7v+vT8bYKeJnjhx0X7OmTs
 nnMeEfTPk6N4tQuCO44lJUV974hC8OPEw9MMJdCqitQx2myEEDol5PVlchSphDIL8YS3SpGJp1d
 IjHr3iYaDgSs+P0sv4MeTLONylS2cJA8OsxDSgBLzF+S6vZqlOY2IVxk4kzNdYzWkHdLWlWf4eM
 PqebJm6Cex8z+wHacDSliPtQwHZ9i3+VQ8OChA5mBGRv1yQpGhcd0cipYF80oy+udhS6QS5H5Na
 AOM0evZ1gNZywDJlLJA3t+f57IJGdKn8fvQpbhZcVW3OfDNDgHc34HASPLhzG6q27xYX2sxYM7y
 HqKf2KW3vWgsYPUy6YbQym9pp+axeDYQ==
X-Received: by 2002:a05:7301:1924:b0:36a:79cd:12df with SMTP id
 5a478bee46e88-389f4c6114cmr1175611eec.9.1797044330174; 
 Fri, 11 Dec 2026 18:58:50 -0800 (PST)
X-Received: by 2002:a05:7301:1924:b0:36a:79cd:12df with SMTP id
 5a478bee46e88-389f4c6114cmr1175584eec.9.1797044329652; 
 Fri, 11 Dec 2026 18:58:49 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770a967sm2104213eec.26.2026.12.11.18.58.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 18:58:49 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Digant Shah <digant.shah@oss.qualcomm.com>
Subject: [RFC PATCH 3/3] test: spl: Add tests for loading ELF images
Date: Fri, 11 Dec 2026 18:58:45 -0800
Message-Id: <20261212025845.817597-4-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
References: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: oSDO7g_ADUU5ebvXd8PlT1MYXAlFAdKS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX2wp6j4EhFjBP
 6QqdS6zs1LFDchbq0FhvHiPuEKMFLlCTOKo9IUSw7SXigwFIPFG06RTCOV1445Ji9QgqtJ0EN84
 +ttg2GS8DqehEklvi4zSdP9QRLdZI/lXRYOGzVucI2KtxiL50F/W3ql7g6dHWsJaBv49hUaZWLX
 IH9thFD8OfYGas4C7dPgGj9efZpbRxFl+V5qkHlJkswwSXBYUsCUhtMfXIqkY9cAYrT8NvCJskU
 zNyoH5r2ZCJMDn/IlMBQdcyb796Fqb8na8hqeSwfhEgERsNABuVheamN2+fzsPKRw2QFrLqpFyv
 dAkXANy1KsBbszDq03XamOvAClq8R+CVyAWKpwst/ZY4qFWQ05tiU33vGBGl8fxZi9WlOC7ZhhL
 oL+qUO78tnNAfjt49DlPD/vEfkphTVp5ReCneWprW2uypU1qEPvinOX77aq8nUA699LnL+a/7OL
 bHl5MVI1HuvsgG8D7FQ==
X-Proofpoint-GUID: oSDO7g_ADUU5ebvXd8PlT1MYXAlFAdKS
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1cb86b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ahIr8dJik3C0xwObIXAA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX3FGvyKe9Jmqk
 kwZ2hy35wvKKYg4M7gAkFC34bPrgGaJ9o4LcjpZYMeq/M7q/QZE7E3j1sa1/zCRWodY31qritMB
 LY4dm9LXfzKERK4x4YV+sSZin1pS07A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120011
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

Add an ELF image type to the SPL load tests. create_elf() builds a
single-segment ELF64 with a deliberately unaligned payload, and
check_image_info() checks that only the entry point is reported.

Register the new type for the existing load methods alongside the other
image types, and enable CONFIG_SPL_LOAD_ELF in sandbox_spl and
sandbox_noinst.

Signed-off-by: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
---
 configs/sandbox_noinst_defconfig |  1 +
 configs/sandbox_spl_defconfig    |  1 +
 include/test/spl.h               |  4 +++
 test/image/spl_load.c            | 56 ++++++++++++++++++++++++++++++--
 test/image/spl_load_fs.c         |  2 ++
 test/image/spl_load_nand.c       |  1 +
 test/image/spl_load_net.c        |  1 +
 test/image/spl_load_nor.c        |  1 +
 test/image/spl_load_spi.c        |  1 +
 9 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/configs/sandbox_noinst_defconfig b/configs/sandbox_noinst_defconfig
index 4bb5c537220..ef640744cc9 100644
--- a/configs/sandbox_noinst_defconfig
+++ b/configs/sandbox_noinst_defconfig
@@ -37,6 +37,7 @@ CONFIG_SPL_NO_BSS_LIMIT=y
 CONFIG_HANDOFF=y
 CONFIG_SPL_BOARD_INIT=y
 # CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_SPL_LOAD_ELF=y
 CONFIG_SPL_LEGACY_IMAGE_FORMAT=y
 CONFIG_SPL_LOAD_IMX_CONTAINER=y
 CONFIG_SPL_SYS_MALLOC=y
diff --git a/configs/sandbox_spl_defconfig b/configs/sandbox_spl_defconfig
index 869a1f9640c..ad76037e363 100644
--- a/configs/sandbox_spl_defconfig
+++ b/configs/sandbox_spl_defconfig
@@ -29,6 +29,7 @@ CONFIG_DISPLAY_BOARDINFO_LATE=y
 CONFIG_SPL_NO_BSS_LIMIT=y
 CONFIG_HANDOFF=y
 CONFIG_SPL_BOARD_INIT=y
+CONFIG_SPL_LOAD_ELF=y
 CONFIG_SPL_LEGACY_IMAGE_FORMAT=y
 CONFIG_SPL_LOAD_IMX_CONTAINER=y
 CONFIG_SPL_SYS_MALLOC=y
diff --git a/include/test/spl.h b/include/test/spl.h
index c5349b06e29..b571e45cdb6 100644
--- a/include/test/spl.h
+++ b/include/test/spl.h
@@ -31,6 +31,7 @@ void generate_data(char *data, size_t size, const char *test_name);
  * @IMX8: i.MX8 Container images
  * @FIT_INTERNAL: FITs with internal data
  * @FIT_EXTERNAL: FITs with external data
+ * @ELF: ELF images
  */
 enum spl_test_image {
 	LEGACY,
@@ -38,6 +39,7 @@ enum spl_test_image {
 	IMX8,
 	FIT_INTERNAL,
 	FIT_EXTERNAL,
+	ELF,
 };
 
 /**
@@ -134,6 +136,8 @@ static inline bool image_supported(enum spl_test_image type)
 	case FIT_INTERNAL:
 	case FIT_EXTERNAL:
 		return IS_ENABLED(CONFIG_SPL_LOAD_FIT);
+	case ELF:
+		return IS_ENABLED(CONFIG_SPL_LOAD_ELF);
 	}
 
 	return false;
diff --git a/test/image/spl_load.c b/test/image/spl_load.c
index 70331d9ea30..652bc562dd0 100644
--- a/test/image/spl_load.c
+++ b/test/image/spl_load.c
@@ -4,6 +4,7 @@
  */
 
 #include <binman_sym.h>
+#include <elf.h>
 #include <image.h>
 #include <imx_container.h>
 #include <mapmem.h>
@@ -98,6 +99,7 @@ void *board_spl_fit_buffer_addr(ulong fit_size, int sectors, int bl_len)
 /* Local flags for spl_image; start from the "top" to avoid conflicts */
 #define SPL_IMX_CONTAINER	0x80000000
 #define SPL_COMP_LZMA		0x40000000
+#define SPL_ELF_IMAGE		0x20000000
 
 void generate_data(char *data, size_t size, const char *test_name)
 {
@@ -174,6 +176,45 @@ out:
 	return data - dst + spl_image->size;
 }
 
+static size_t create_elf(void *dst, struct spl_image_info *spl_image,
+			 size_t *data_offset)
+{
+	/* Payload follows one PT_LOAD program header; keep it unaligned */
+	const size_t phoff = sizeof(Elf64_Ehdr);
+	const size_t off = ALIGN(phoff + sizeof(Elf64_Phdr), 8) + 1;
+	Elf64_Ehdr *ehdr = dst;
+	Elf64_Phdr *phdr = dst + phoff;
+
+	if (data_offset)
+		*data_offset = off;
+
+	if (!dst)
+		goto out;
+
+	memcpy(ehdr->e_ident, ELFMAG, SELFMAG);
+	ehdr->e_ident[EI_CLASS] = ELFCLASS64;
+	ehdr->e_ident[EI_DATA] = IS_ENABLED(CONFIG_SYS_BIG_ENDIAN) ?
+					ELFDATA2MSB : ELFDATA2LSB;
+	ehdr->e_ident[EI_VERSION] = EV_CURRENT;
+	ehdr->e_type = ET_EXEC;
+	ehdr->e_version = EV_CURRENT;
+	ehdr->e_entry = spl_image->entry_point;
+	ehdr->e_phoff = phoff;
+	ehdr->e_ehsize = sizeof(*ehdr);
+	ehdr->e_phentsize = sizeof(*phdr);
+	ehdr->e_phnum = 1;
+
+	phdr->p_type = PT_LOAD;
+	phdr->p_offset = off;
+	phdr->p_paddr = spl_image->load_addr;
+	phdr->p_vaddr = spl_image->load_addr;
+	phdr->p_filesz = spl_image->size;
+	phdr->p_memsz = spl_image->size;
+
+out:
+	return off + spl_image->size;
+}
+
 #define ADDRESS_CELLS (sizeof(uintptr_t) / sizeof(u32))
 
 static inline int fdt_property_addr(void *fdt, const char *name, uintptr_t val)
@@ -317,6 +358,9 @@ size_t create_image(void *dst, enum spl_test_image type,
 	case IMX8:
 		info->flags = SPL_IMX_CONTAINER;
 		return create_imx8(dst, info, data_offset);
+	case ELF:
+		info->flags = SPL_ELF_IMAGE;
+		return create_elf(dst, info, data_offset);
 	case FIT_EXTERNAL:
 		/*
 		 * spl_fit_append_fdt will clobber external images with U-Boot's
@@ -345,13 +389,17 @@ int check_image_info(struct unit_test_state *uts, struct spl_image_info *info1,
 			ut_asserteq_str(info1->name, info2->name);
 	}
 
-	if (info1->flags & SPL_IMX_CONTAINER)
+	if (info1->flags & (SPL_IMX_CONTAINER | SPL_ELF_IMAGE))
 		ut_asserteq(IH_OS_INVALID, info2->os);
 	else
 		ut_asserteq(info1->os, info2->os);
 
 	ut_asserteq(info1->entry_point, info2->entry_point);
-	if (info1->flags & (SPL_FIT_FOUND | SPL_IMX_CONTAINER) ||
+	if (info1->flags & SPL_ELF_IMAGE) {
+		/* The ELF loader only reports the entry point */
+		ut_asserteq(0, info2->load_addr);
+		ut_asserteq(0, info2->size);
+	} else if (info1->flags & (SPL_FIT_FOUND | SPL_IMX_CONTAINER) ||
 	    info2->flags & SPL_COPY_PAYLOAD_ONLY) {
 		ut_asserteq(info1->load_addr, info2->load_addr);
 		if (info1->flags & SPL_IMX_CONTAINER)
@@ -406,6 +454,9 @@ static int spl_test_image(struct unit_test_state *uts, const char *test_name,
 		if (type == IMX8)
 			ut_assertok(spl_load_imx_container(&info_read, &load,
 							   0));
+		else if (IS_ENABLED(CONFIG_SPL_LOAD_ELF) && type == ELF)
+			ut_assertok(spl_load_elf(&info_read, &load, img_size, 0,
+						 img));
 		else if (IS_ENABLED(CONFIG_SPL_FIT_FULL))
 			ut_assertok(spl_parse_image_header(&info_read, NULL,
 							   img));
@@ -423,6 +474,7 @@ static int spl_test_image(struct unit_test_state *uts, const char *test_name,
 }
 SPL_IMG_TEST(spl_test_image, LEGACY, 0);
 SPL_IMG_TEST(spl_test_image, IMX8, 0);
+SPL_IMG_TEST(spl_test_image, ELF, 0);
 SPL_IMG_TEST(spl_test_image, FIT_INTERNAL, 0);
 SPL_IMG_TEST(spl_test_image, FIT_EXTERNAL, 0);
 
diff --git a/test/image/spl_load_fs.c b/test/image/spl_load_fs.c
index 935078bf67b..769e4af4e47 100644
--- a/test/image/spl_load_fs.c
+++ b/test/image/spl_load_fs.c
@@ -398,6 +398,7 @@ SPL_IMG_TEST(spl_test_blk, LEGACY_LZMA, DM_FLAGS);
 SPL_IMG_TEST(spl_test_blk, IMX8, DM_FLAGS);
 SPL_IMG_TEST(spl_test_blk, FIT_EXTERNAL, DM_FLAGS);
 SPL_IMG_TEST(spl_test_blk, FIT_INTERNAL, DM_FLAGS);
+SPL_IMG_TEST(spl_test_blk, ELF, DM_FLAGS);
 
 static int spl_test_mmc_write_image(struct unit_test_state *uts, void *img,
 				    size_t img_size)
@@ -439,3 +440,4 @@ SPL_IMG_TEST(spl_test_mmc, LEGACY_LZMA, DM_FLAGS);
 SPL_IMG_TEST(spl_test_mmc, IMX8, DM_FLAGS);
 SPL_IMG_TEST(spl_test_mmc, FIT_EXTERNAL, DM_FLAGS);
 SPL_IMG_TEST(spl_test_mmc, FIT_INTERNAL, DM_FLAGS);
+SPL_IMG_TEST(spl_test_mmc, ELF, DM_FLAGS);
diff --git a/test/image/spl_load_nand.c b/test/image/spl_load_nand.c
index ec242207948..f9b6f544c14 100644
--- a/test/image/spl_load_nand.c
+++ b/test/image/spl_load_nand.c
@@ -54,3 +54,4 @@ SPL_IMG_TEST(spl_test_nand, FIT_INTERNAL, DM_FLAGS);
 #if !IS_ENABLED(CONFIG_SPL_LOAD_FIT_FULL)
 SPL_IMG_TEST(spl_test_nand, FIT_EXTERNAL, DM_FLAGS);
 #endif
+SPL_IMG_TEST(spl_test_nand, ELF, DM_FLAGS);
diff --git a/test/image/spl_load_net.c b/test/image/spl_load_net.c
index 0030dd52459..b8295c373aa 100644
--- a/test/image/spl_load_net.c
+++ b/test/image/spl_load_net.c
@@ -278,3 +278,4 @@ SPL_IMG_TEST(spl_test_net, LEGACY_LZMA, DM_FLAGS);
 SPL_IMG_TEST(spl_test_net, IMX8, DM_FLAGS);
 SPL_IMG_TEST(spl_test_net, FIT_INTERNAL, DM_FLAGS);
 SPL_IMG_TEST(spl_test_net, FIT_EXTERNAL, DM_FLAGS);
+SPL_IMG_TEST(spl_test_net, ELF, DM_FLAGS);
diff --git a/test/image/spl_load_nor.c b/test/image/spl_load_nor.c
index f53a6724e27..ac89805d580 100644
--- a/test/image/spl_load_nor.c
+++ b/test/image/spl_load_nor.c
@@ -38,3 +38,4 @@ SPL_IMG_TEST(spl_test_nor, FIT_INTERNAL, 0);
 #if !IS_ENABLED(CONFIG_SPL_LOAD_FIT_FULL)
 SPL_IMG_TEST(spl_test_nor, FIT_EXTERNAL, 0);
 #endif
+SPL_IMG_TEST(spl_test_nor, ELF, 0);
diff --git a/test/image/spl_load_spi.c b/test/image/spl_load_spi.c
index 80836dc0dff..a5aef886fdc 100644
--- a/test/image/spl_load_spi.c
+++ b/test/image/spl_load_spi.c
@@ -39,3 +39,4 @@ SPL_IMG_TEST(spl_test_spi, FIT_INTERNAL, DM_FLAGS);
 #if !IS_ENABLED(CONFIG_SPL_LOAD_FIT_FULL)
 SPL_IMG_TEST(spl_test_spi, FIT_EXTERNAL, DM_FLAGS);
 #endif
+SPL_IMG_TEST(spl_test_spi, ELF, DM_FLAGS);
-- 
2.34.1

