Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC22606A324
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mabmxdqk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZjTYID8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfgqxaKD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 66B3E60717;
	Mon,  7 Dec 2026 12:36:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 63F_A5zGafgU; Mon,  7 Dec 2026 12:36:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74207606A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796646974;
	b=olbMWNfXjV5M2W2cqQRe5OHIEbe7PH4lUZMkNO5Harz8z4tp5hwAvQkJz5haVvqsY2qf
	 33APa/2XBHbJECwHwDiRuIkfOQp0x3VVuu9ZVooyAJi8M56FFFnvKZNXZtD95fEYAyA71
	 qxxMzBqjwGljNQCcMFT3SwCXSA0HSGvCece1UQSuyrjJS8satAujYl6CS8CFcb3lk/JkW
	 qoil1cwX3gAU/E/GlrgMluQfBZMOMK68GxfL/2IhhFH5wH2hWpBgn+WRuqrfSrYdekt5g
	 XcSt/eV3/jzHyl7+xuWyIEzLEdEKVbeL5JUNRXQCie16Zs+9wX5uik5Xki9zfUwhVBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=d3Q7+sSY/YjV0ZMK/O++Bv+Z9QsDMjkuRGrC1yp5qLw=;
	b=PO9MFR9tKRBSGmwu64FSuTipw/JlHYbgkEUKh9qNVz9fl06Xlmafc/icRsli16cZm2lf
	 2+cr0bMD4Kay+c2S6n5nhyusOhVotN1vjqGFdKAwyeHRd+5Wn4V4VbUhCnYlvDhRmONKA
	 uqtIVX0lxBVziYZsgflK7GbexrnvngsftdDWSqTSkRGXeHIE9NtjFj3/gQrxeZftiDtH6
	 mufOsBUukY02vBPfmDegAjxFrhjIU/dnEIRNBxxbEm5FnV9iv3XjjDQjM+UrMUdVCWtfk
	 O6cqJX63fYtsc12pYsqvuagiVxKwOzpj0YUSZZCd6vZsaX2KyOT6sKw5qDoB+k4U9qQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796646974;
	bh=d3Q7+sSY/YjV0ZMK/O++Bv+Z9QsDMjkuRGrC1yp5qLw=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mabmxdqkb7rKO2h1QCBbzcSJsehcA4bftZrc1gwxDst96A24eOvQV2O5SSdkIYfta
	 EBRuF8YX7e28HTgkrMTC+h9vgdhvCsDbPQDXzeHw9j31QCeGXxHrhwvXYgQeIQlzrN
	 tiB3cr2Oyz0L0+mMgho9dtqBPHKka90V3C1kXyP6xcWqoSSN6BE5tIqCYxBmIp4m1r
	 ofvurk+lOoi6g9Pyu73HJTeM33v9H22gdOyKv5dG0pYPRWtu7x3k9IGXo8BvKlHMFs
	 22h5YvJ28Ihklik1CEZt7L78ho1e8WKdFL4jKbH9y9GpegGp29+fOOxX6BTugRfQv5
	 4XXT9FrmPQz0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74207606A0;
	Mon,  7 Dec 2026 12:36:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A5B72FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:36:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4096B4010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:36:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V2Bx7kNnF0CT for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:36:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9591340085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZjTYID8; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hfgqxaKD
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9591340085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:36:10 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7ArjZ63839712
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:36:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=d3Q7+sSY/YjV0ZMK/O++Bv+Z9QsDMjkuRGr
 C1yp5qLw=; b=TZjTYID86hXVq/zWBXda/LrbChLbZL/1bfyURD3ddB3a/QprIvZ
 iY5NCbyCtM6XEtY11GdbbTcjmuF0Jwyj2qwUEVe2W9p2o09RFV57h+BYkk/EnsBO
 rlQ1suVlzfN87ZRJjnrZFwNFsG3BVGjFgp3gKozr4Ahz/XWrbIpFT13EsvKorHh4
 vkHvn2l4igPoiBHWxOE/DdT6JQHwC7K4rG/aR+e4cH9TGqsbGQxQd7SdnTxlLIFW
 bDocPyFZPbYGMCk+dznwKaX64sSvxIFwajol8fZIldd7xnzxeKNvdI64f/RkGXo5
 wSSG0oqEs+SXB/18r+7oTmr2FG6jq00rsfA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8bvk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:36:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso4120018eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796646970; x=1797251770;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d3Q7+sSY/YjV0ZMK/O++Bv+Z9QsDMjkuRGrC1yp5qLw=;
 b=hfgqxaKDrWBaRFUfO9rQNsMknLtmeyo8qYjIc0IF1yLI22IOomIc3zR6DHPOPH1ITm
 yKz7gQmeZX7RDSG3Z3vKbBP34syMFFaithBfoymIDVcRc+KVWguWVDSYyqqdYgtAC9J3
 X3blHC2hFbu+ijJ1XkkxNhs1b7HZNv1iumpf4f5HymqPjD1x46xGJqswQEXwyUu53j8c
 Ue/rvTvRz2NLLccbEofp7a/mQ0rxa/FdA35VG/ehDYQ+HaY0mG/C1Q4zL3n0/yTpH/Rt
 kAAlZzjUvBVyX6fC5QRQ7uc0DSIwpb7pupGY+g2sQVs1+EubLrFuzCLVBVcBvC9KGmMd
 hSMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796646970; x=1797251770;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d3Q7+sSY/YjV0ZMK/O++Bv+Z9QsDMjkuRGrC1yp5qLw=;
 b=J/eAMH1WhZr3WusQS84KEKL5Wg0O27JARlOW/wZSyaMXh8HQPR0ZsJhcu/fvReAgvD
 vc1NjM/GSV+buxiJnLziS8reByI8W1miET12kNVFJwBABnp4uZkYAiBAdQ8mV8c4XmuP
 /c2/THRlNWAp/MP8x07oL73lp1pPrBazvfLKnlQTOUFHHv4ijKiAvxW2KJzboTME0J7V
 y5z7CcGv5BNT2eWx9zx/6Fc75K1bDKOdMSqVE9YMPo+xnPEuX+F8guxLCWObUMhioUry
 CvmD4O9fY8Gpf8cW84dDzyFc6/SuDIXsl6S1NA3HZFk2mtm+kcqNZo6L7N8rAk/8Kgsx
 SV0g==
X-Forwarded-Encrypted: i=1;
 AL+hErF+gKtox6pKfI9pJNlU4CTHZDeLh6FcbdflJ+Li5IFzt9SpzXoB8jeOrh4iHhVK+YYlvx6boQ0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGszw0yz2CmpgySALGv6QtM9ZxB7bGtwZaD0lMIkpnJYwXkAjEy
 eImatP6l7W1xmoF4YuQ2ucURWVcRzl1gBGSfFLr87uaUcqH2K24mpfVCysp49RltH7oUlrwM7tX
 8CrzrWnXZLQnnf5GK3RCvjd3eTL3S1BHJbaneh0Eenp1+pJOY0zwgj4O2CG6OPyKKngQV0kY=
X-Gm-Gg: AZFdTZd7HhVu6yfPNwTzBKrSgErYCqdtRikw5euwgjw9qM64iW4jGXIgoV9HGKfDbLd
 seXnCINbjRbxCSGwE88WynBDrErT+UXVn2EyrBYLc3Pw/1bwT6ogAziDnYdQbltZpmINgs+6pDx
 wVAcY2yM/JMSY05jCvmH312WiB8uwbWBkIXrs+7UjXArHwdiWM8b8MA0jY2SavFe7T1u1Z3G3Fp
 ld8tiBQ5SDWOOEMpY7GlnRGXZJq8Ocm+ux5hhJZElf3CYuKqfEj9xWuOv/7MVn6GuPikwuwLAHG
 57bDQqaN7i1du3z3jD+4ErfWYT37QII7PczHPPZ/M/TizgbiZmqMONUu7qDtmzzG+ssseJPp38L
 uX4A6fdL0gGIpy2b08oOm3vP0Bo2uAEC9qNQUvhBQQLWcYLPsvMYNLm9ny+u9bdIIXz6CIRd74Z
 baQvt4OwcSVgLTJuChPur8SO7rDJnmgJS+rusW1d6VPW/LlmWt43yjfXr3niQptMaHGNM=
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id
 5a478bee46e88-3875219719emr14791650eec.27.1796646969432; 
 Mon, 07 Dec 2026 04:36:09 -0800 (PST)
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id
 5a478bee46e88-3875219719emr14791617eec.27.1796646968827; 
 Mon, 07 Dec 2026 04:36:08 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm44222751eec.23.2026.12.07.04.36.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:36:08 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com, sjg@chromium.org,
 aswin.murugan@oss.qualcomm.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v1] drivers: soc: qcom: smem: clear cached pointer on init
 failure
Date: Mon,  7 Dec 2026 18:05:58 +0530
Message-Id: <20261207123558.3679124-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX1IHNuxTcfBex
 mry7f3oFueRA3pUf5D4YaON5Nb10EFSNDN19i4QatNUljfNTTFnzR47k+rmgBWJ+yJKUxfYnaID
 Ih6xVYVPdlXmXGkf33CTG0L7J/Mm+BkrQP2/FKK74PWU4BpXvSokT1F3sKU6NlFU1rgGgFmw7oZ
 DMdxB/PRN8hwToSpDqPvxLmWZYwH0mFt4epJWv42FG2gpdRLIX0K5WsA3+TR3XOc5Q2VD1CVRYV
 KgujTk2iroMoXk6R7gQUIIDhs3fJBDIyq/UVvhyuy/PkKfMgjB6pLkt/i3Fy9I+21PQ+dm9n3nt
 D0ARz2NSGAPASF1kYjHpjsDExQWk9eWodYND0VSzy7TIL/NteiOuVNaHr/xdHtMocGVhLRiZBMR
 Ncr96/UtkYp9sxU5Np4MVEHIzAECpLW0GoTkOsfWOYeWWL1uukZRYg3DKLV25E83mSvU5jHZ8qB
 h0OeQaLT1UOYGTZmzkg==
X-Proofpoint-ORIG-GUID: xaRaXLE5k7r0V6c8rhJbcRInIpR222QH
X-Proofpoint-GUID: xaRaXLE5k7r0V6c8rhJbcRInIpR222QH
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16a83a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=IvUVXW-8feqprRc81ywA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXwxlWvgDxY9t4
 aFsXFiTzV8NtmpinK8wRqHY1WoXSK/ebUXmE7Rsevzh7Foiqrn4peGLvGPKKhUOPhqyivH+hty1
 BrgEvuI2+B+ts/MMALcqK20tD4Xwq+M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

qcom_smem_init() caches the SMEM pointer before initialization is
fully validated. If initialization fails, the cached pointer remains
set, causing subsequent calls to return success without retrying the
setup.

Clear the cached pointer on all failure paths so later calls can
retry initialization correctly.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index daf7d9577b2..4403c42edc4 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -1040,8 +1040,10 @@ int qcom_smem_init(void)
 	num_regions = 1;
 
 	node = ofnode_by_compatible(ofnode_root(), "qcom,smem");
-	if (!ofnode_valid(node))
+	if (!ofnode_valid(node)) {
+		smem = NULL;
 		return -ENODEV;
+	}
 
 	if (ofnode_has_property(node, "memory-region")) {
 		ofnode_read_u32(node, "memory-region", &phandle);
@@ -1056,6 +1058,7 @@ int qcom_smem_init(void)
 	reg_size = ofnode_get_size(mem_node);
 	if (smem->regions[0].aux_base == FDT_ADDR_T_NONE) {
 		log_err("Failed to get base address\n");
+		smem = NULL;
 		return -EINVAL;
 	}
 	smem->regions[0].size = reg_size;
@@ -1063,6 +1066,7 @@ int qcom_smem_init(void)
 	ret = qcom_smem_map_toc(smem, &smem->regions[0]);
 	if (ret) {
 		log_err("Failed to map toc\n");
+		smem = NULL;
 		return ret;
 	}
 
@@ -1074,6 +1078,7 @@ int qcom_smem_init(void)
 	if (le32_to_cpu(header->initialized) != 1 ||
 	    le32_to_cpu(header->reserved)) {
 		log_err("SMEM is not initialized by SBL\n");
+		smem = NULL;
 		return -EINVAL;
 	}
 
@@ -1083,8 +1088,10 @@ int qcom_smem_init(void)
 	switch (version >> 16) {
 	case SMEM_GLOBAL_PART_VERSION:
 		ret = qcom_smem_set_global_partition(smem);
-		if (ret < 0)
+		if (ret < 0) {
+			smem = NULL;
 			return ret;
+		}
 		smem->item_count = qcom_smem_get_item_count(smem);
 		break;
 	case SMEM_GLOBAL_HEAP_VERSION:
@@ -1093,6 +1100,7 @@ int qcom_smem_init(void)
 		break;
 	default:
 		log_err("Unsupported SMEM version 0x%x\n", version);
+		smem = NULL;
 		return -EINVAL;
 	}
 
@@ -1100,6 +1108,7 @@ int qcom_smem_init(void)
 	ret = qcom_smem_enumerate_partitions(smem, SMEM_HOST_APPS);
 	if (ret < 0 && ret != -ENOENT) {
 		log_err("Failed to enumerate partitions\n");
+		smem = NULL;
 		return ret;
 	}
 
-- 
2.34.1

