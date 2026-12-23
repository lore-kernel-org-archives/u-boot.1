Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D018606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UGdlWVOJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RqF5Wb7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY912GzM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33A1F810D0;
	Wed, 23 Dec 2026 17:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Eal4x0uj6Px; Wed, 23 Dec 2026 17:57:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E68480B49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048657;
	b=Z59qKaarXTj7Q7WcsEtxB2KFkgiOzZSjicKciHNAVNh7w3VN8HTHBOYtDZGmWZQmNUCN
	 r0NV7+0iY48mlWC6wDpLhCluu/3zBCutMU05eD2ri/9wgUAny4Yq8cUUNu4JK71/lJ5ai
	 Nl5vlDfEvi9u5rkFNwJG6gmwa2No01rdjeh03ojW9j8D8ed6L50aob7dtq5hjjhf8zF0X
	 dEVo5dUTUHlUmaKf5zO0XMnBJ6WY65QKnz29t7RXNgr1CEixo2k6tW4yRjUtzWweAUtdj
	 dbIx1aYQCOe/sYb0dhcab4qeSExkkt2cvj2g+d31Rfp0SVYtpNkXZQrHHEy+62gXxVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KPWIT/0zQ1uYKRP+hPnb2VSwvOHFyPgkKgQliOifH0E=;
	b=cm2nI1AW4YqHxohv4GA+jUlkqfcRm+2dDeOfha3gv56UJ7vav90/PAotgXfBrM8cRCcL
	 MtydAqvi1X3sPgs2xOdd49ytWf/pHbZJX4L266AC1Zmzn4JBrM/GuUhSCJBUlFSMG0xQR
	 vYKa4rR612C7CrnjO8qtJn585Rca9f9mnS0ayzfoqHPFBm8AsXOVw5rqMSkLgpAASM/8H
	 IuidYedSf/9dj/VUkqC/gwoZP3XdhUHJU/ffWbbLkWeCb017UYEst5oLRxSs419yUNVw0
	 DIY3gQL8unp/dtmnfATzlZiq2uYWxVaH/BJsF/E9EJtbtw4H9cCXKvL9vIP9vRK0H4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048657;
	bh=KPWIT/0zQ1uYKRP+hPnb2VSwvOHFyPgkKgQliOifH0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UGdlWVOJbJDIp4yuEEioht5s1nwqJFSDHzGj2iqYEp0/n7f606yn8GWNPC5IdD4AY
	 pRNHJfMPttrjovCML8y9P8jKb3fz+ChopI5kVi2/jzKPsoLSPAJhh+4wMUeKRzlTeC
	 tsIDX2OZTYIpvDzNdvxaFOzCYSAp3VYSf8slASsrco5hUZlW2TfW0cQfC07c21uCPf
	 PsSOD4gtHC1+N3ZBG2nsO8DLkUOqn/zZZrX/OzZjMk35f5ZpwfSm/OAeZJTCu2JygP
	 turQJh0swkg0mQQqjK9q9nurcAflD+1PkWviLgp/vgxt6lR1v4wZmQ8OztNSDC/Rnf
	 sUsxVVCJ4NQlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E68480B49;
	Wed, 23 Dec 2026 17:57:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A02321A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 859D1400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RJtJPbXWVrCu for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC79340098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=RqF5Wb7q; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=XY912GzM
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC79340098
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:34 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFq5a62702288
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=KPWIT/0zQ1u
 YKRP+hPnb2VSwvOHFyPgkKgQliOifH0E=; b=RqF5Wb7qjUbBKg3A93f0OpvvaE8
 xQglLlzZi1LTpEdYQVBND4kO/u1JD6MFH6lgKrZeB9K/1S3/PT5DGPxXgo6nyDeN
 jiDymO7UcWDU1aNcRdMAlo4Ph4MwRHqPQlToWKXcm5TRRckIk49sKyQYbdUpLH7n
 HcToKIoyOlj6WIWFJ5ZVg1hLz7Mk2y/w4IE0p2hAlepJqvhv3orPEzTFEQXFSHOA
 UOVpXwp/oOaWnajIljP6/6uCUcZC67UEgUaWyh3lvGg4CZgrwSUQh720SRRt/Ij0
 HE5H6+7uh3AEubJOqoaxwCWu9LCqUVCF7yExvD6lNVtps1nkZJC2OJoFAhA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9pnw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38aa7b42477so3364898eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048630; x=1798653430;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KPWIT/0zQ1uYKRP+hPnb2VSwvOHFyPgkKgQliOifH0E=;
 b=XY912GzMGi+fZIC3pGELzrwbdWB2jHYVe7bGj/UYmTNEJ3rkUd3KjJ0hMrOtIs4LQp
 DOBHIN4MB92/Q6siXxaMm51k/a/ZjfLH0+3z2AHfh4XadgbahS27XpUjQwxNEjEcsQh8
 48JVIK8kwq73cTVHfvQX2Z0AKLMx3uDyx59MAMtyeDv/unL51IezO5DyuDoOOGjfE2Ra
 4mFjv8AQoWVjqtf29ZwI/dqk7xs1lQPbxWHCXQf68SXtrvmvT3Uz9yE/z1VigoNQ1yjQ
 nzS2SH9HgywPh+sTpvKF3kXUn1Cu1DCCuJaPWq9nFh5OeZFp1iaTlUPsuaxVd7QS6YyA
 Fwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048630; x=1798653430;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KPWIT/0zQ1uYKRP+hPnb2VSwvOHFyPgkKgQliOifH0E=;
 b=iJN6LCRPS0mUnftJ5qY5sRHco3c9hl6H0VDvGzVMHy/Dp5IXhLzlEfkqpOdyox72B2
 VnGDZ52B9TGfxb98pNy8kk66Tqc9USGqs2LGceHan1uu327iOZ97qF7DmBdUvtT8Xi9S
 iMfRHkrNFjCQ9jbTA28Pv6gzOj+IVBkWIBZr4/X6XSFRs3/GD2dRnaEd3B5ocoGXZ5dW
 SYs4a/vPnSEBXhJovFND+wbyjF6/a6XERsLENLXSbNwyXH7ne++hOuUxWOJiPmdD/r+a
 P+g5T5RUi51juGmXI/SJuWQGLaV9gOhMMMWUCAR2CJmrbRHxtBRdjVwmIA5SfyER2Xui
 WSWw==
X-Forwarded-Encrypted: i=1;
 AL+hErGInGn87qYNO8KctSORIDJ4XTP0XAXQaioXLQOYZgZ8JqaQqRGq3I/XERytVQ5Wc9ZbotTGHuI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH3mxjjP1vc/uH/ufWM96ye7nCcFlu87SP9P3rR0gGkhoKAPk1U
 vZoXS8ocoVXLCOSArtb8IOlXA7/qan9E0I9LcrNS1ot7QAD1non0Qs+jjy4IGZvgCPxBXVydg7z
 InRMRpedQICTYEOVc+8fancBLFT3BUqtlMpp3wh1PssKJdxS8GtstgLncaNEtSSfEJWtXVQg=
X-Gm-Gg: AZFdTZco+JzibRO7FwlCWomosjNFDrqvtu6iWw8xZAgZgPB+tWodH6V15zj0keZ/tla
 0LQw5n9ajHi0cCGby4SM9gVs8yEkpPlyVK8IHEQVcBGbwQgb4ZEEHYB+VGg4WNISFi2IcNsohk0
 y16kwFCBztIiaeml7klf/JiyW+bGy6Ha7CIu0CsYCS5OVEppE6q63fz3liW+ra/2rQaFLNI7FJq
 brXWIRX4jcEMDZ600W65JCClok7GejZLoYQJW1De5bnEFA4K6h+gmYOox34JDHFI3Cmcao9uYAA
 +u2OswDyGyHaKYyZo73llAJQqmurPcpnduoeMc9KAshelWGwvBn87vtdboy/FCEqbEdLOhQOpDc
 gV2zIfBGb7bYa+RVlXh2f79wqGtFJs/koDUrE8xX2amNLDbZeYgZqnSErA9e1BLwQlGTgp1wQEI
 dPMAenNgHMlOgUv00CURCgpOaW78CNWRakwmJG2PDaIHzZZB1N5PN4xfIH35GfV91f/wYoz6Q5r
 187Cp0=
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id
 5a478bee46e88-38b2796e5c4mr8195620eec.28.1798048629355; 
 Wed, 23 Dec 2026 09:57:09 -0800 (PST)
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id
 5a478bee46e88-38b2796e5c4mr8195579eec.28.1798048628824; 
 Wed, 23 Dec 2026 09:57:08 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.57.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:57:08 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v8 7/9] qcom_defconfig: Enable Shikra clock & USB driver
Date: Wed, 23 Dec 2026 23:25:40 +0530
Message-Id: <20261223175542.2916764-8-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
References: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2vqbxxoKbVWqPdGVKC8NjvQ_9GW5O5Iz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX018seWypqKT3
 EFOYr/Y7YV3aD/V/lPAjdQX4221xcehfnFSnaErGIwOp1DtuIbGUV7d5AQqRE1c/ZjM1Q3kFbwW
 qDxR2+4fwjjOLGjDxbZBwRSAuVDpa/I=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c0b8a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=uqFMpbG4MC8BjM4yXrYA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 2vqbxxoKbVWqPdGVKC8NjvQ_9GW5O5Iz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX7QsibxczEwHs
 iyJpsWtp7hRtKH7Y73v7tg8mApWSzfSfsIAAIs1nxaA5MXXk3ilECGEuoFk8AKp2z+dkEEqumOk
 G8ZTwGbJcSFFQGemiWNB3PV8voQhzZxGCCkt9BrGGUSTyINc9FnCTcsDrMfl4UWF2MhIwMXZANI
 W2cJQsYPlPOMH5qZamz0Q1VhtXynwiUXhVZnShlMG4/n0I4I42i0L+P20rlrhmT/nplkCo6omsv
 wSauQPLxcG5xGkqG0Qv8QhYKSmA9R1UAnjkOHuRea+7PUv/ZejpyPWLFzOi1kGi7pY27qWtnJez
 eXWqoPM6gH0jTh9AQasYjEb8Usl+3iFBQetR13nce3F4xF9cPnS8P2hIjG4tTl1nmc7VGtfOXT9
 4vSchKWOcv+QxhWwS+nQkpV0Eygy6PrKkBZl9jn3UWqsjIfDjrqvsapMAhcgkMhs5+CSgjj3RHr
 bjSQqaBifKamqy3Qf7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069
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

Enable the Shikra clock & USB driver in Qualcomm defconfig.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 configs/qcom_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
index db399d92c44..0b26e280ffc 100644
--- a/configs/qcom_defconfig
+++ b/configs/qcom_defconfig
@@ -62,6 +62,7 @@ CONFIG_CLK_QCOM_QCS615=y
 CONFIG_CLK_QCOM_QCS8300=y
 CONFIG_CLK_QCOM_SA8775P=y
 CONFIG_CLK_QCOM_SDM845=y
+CONFIG_CLK_QCOM_SHIKRA=y
 CONFIG_CLK_QCOM_SM6115=y
 CONFIG_CLK_QCOM_SM6125=y
 CONFIG_CLK_QCOM_SM6350=y
@@ -113,6 +114,7 @@ CONFIG_PHY_MICREL_KSZ90X1=y
 CONFIG_PHY=y
 CONFIG_PHY_QCOM_QMP_COMBO=y
 CONFIG_PHY_QCOM_QMP_UFS=y
+CONFIG_PHY_QCOM_QMP_USBC=y
 CONFIG_PHY_QCOM_QUSB2=y
 CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2=y
 CONFIG_PHY_QCOM_SNPS_EUSB2=y
-- 
2.34.1

