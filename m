Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C06606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MNDWoblC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YU1tw2jK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KOkjh6dp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 837B8810BB;
	Mon,  7 Dec 2026 12:03:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r9x3GR5ETe0E; Mon,  7 Dec 2026 12:03:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CAD2C80F49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644996;
	b=IojGLnEwEk/FCm7jUU7ZyiooqRuLyeyLGgvtOf9FGGC4s2PZy/s2YOHXnCC0misw5gHF
	 g20zbjjvg71UQlP9FyYO8GlBqHlhNRAjmssr1Cz84SRkSmP1BOc/iE4dcDzZnt3yZSWIM
	 FmCAIJxbtfAQXCfM19iYbJ2UbY5460OP6PdCEFcfTNFQgnFtW2EQWnGRZ6EIrUE1ZMnT1
	 qmM/YTt1axyFnHp4h3rew7eV3IN4bmtpwfoHh8aapdcV+hgN9xy/3v2qsEDlNr2GQ4W1w
	 hhK8zn3YLol69u4R0SLeumfQ4Baptt2OPn89vkF4djqoQpl5efqzD3G1fC2vfbxaOFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jYeLB6+QYQS5tfXYNToMI4fc8E9bNTQ5n57g9yKHZf0=;
	b=WZ4uaCLc7XIQxD8r3750ScU2j5QKjd7z+PgOQJ38Po34JfQ5rPn325Y2Q7wIU8IcrHEp
	 Ddxsr2vCrTRAzKr7a6miYYwcFq1MiSadwOkqk+MY+JzZ6c2BiqAsc2c3I7bjROXlrvdui
	 QUFiIk3R8HFhDNYW5w8QEUAwCWAg2USN4Mg3othslucMqF6rX6D1GLFO5GN9o55AgWXy1
	 4LeO2AQFGlsRMk1VwGnfgLi8fUIf7ByMyyuQJi2WSUtnhpYWyIRfMUW9cKydBjmibD1Cd
	 +f5Eucc385afgULVo3QwCnFwh28LuV/0L7jycieoukNXtR7zjXpbrQyL8J7fEIXr/rw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796644995;
	bh=jYeLB6+QYQS5tfXYNToMI4fc8E9bNTQ5n57g9yKHZf0=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MNDWoblChAPWAyDOJFZW63YzCxm4hktVECYWzcF7H0CdtOqVjWu+lAI7OqM9rjcME
	 4TLswm/XL0ZKSCCeBrmkfA9WpHuJt1R8YXuCh/9fE1j+FEr4uP2+s7kWIjC+7lZ/uc
	 rqaaoPC9filE0UbY53FXjO3mhi5ivQz24q+LJZnfweuGOz/c/0djPyjlKByFBLxbMW
	 LARhHMie1vp89rta+OCXcWFEPEo7hhWrx2n3r2xZNpsbrYwxq/zuCga2lNHcs998os
	 c4AoJ8FL06px//RirTWXCW1kLYFKyMF72D7W9jz7Q/7u4pjdNPTrMlV0qdGch13p24
	 r9hu3EvNiskbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAD2C80F49;
	Mon,  7 Dec 2026 12:03:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 744F12A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 660BA40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Myvh9Ll9cWj for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 84CF04010C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=YU1tw2jK; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KOkjh6dp
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 84CF04010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:13 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQBEV2404898
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=jYeLB6+QYQS
 5tfXYNToMI4fc8E9bNTQ5n57g9yKHZf0=; b=YU1tw2jKYOlj4WBHLIXAISgnh4x
 fY/GRutU22ryxJZofAqyvEfoaztnMbEDEEU0KEz87bYEveM/BiN32vr/8FRMtRCl
 mAJqDuPzrCidOJ/lAEr9+3+SLnsLCHcVExS7bZq+wsTgYmMo1UERcaSK8Et+pKCQ
 PXB++hq1QtqlLxjpJbTy2O+SW6PzquPUlYY+EqCNpz0ZydqoQLm4pH4bd1s0mNO0
 0X2xO/ZYEr1npz6G0vVauCr/iF9O9ROrq0cY8z7GU3EE534Bi1NRTQJ65wjK8hOt
 uxE1Q3sthjKLrV6cKhSZqaxZ5EKiOI3+N/PSRJbORO7bJjLW2ZZZihnSFbw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0skp8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:03:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33713e5e6daso5278345eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796644992; x=1797249792;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jYeLB6+QYQS5tfXYNToMI4fc8E9bNTQ5n57g9yKHZf0=;
 b=KOkjh6dp0sCft+oFV7f9PEm86FLviKy75UVssc+2PV8BbKP49/6P42LHnDA5L+nSi9
 fpMdC+saQCvrTnUS0bUdZnNwfiEVjDLfvVMtzSB6Fi7WLtoUgkhZzDHe6wXnbdgqa2Rk
 wrSk2KyH+f9JpJHR8O//s3NvoIuaF3XvKubJi5X1xnko2hh4Tzq9wMZUAyKIehv8K+y7
 6hLKRhniJDVj9PbtAMhceahhEVqqlJpN+Vs3bRBX9FBFDO2+Rf1boHqh/V4e9+tKUScb
 mSJMuX2KAd1t4tU5XrgyNJq6oCGgqpi6Db1jTW0nBKEoQXpElT1Cu3f+JqHOHfJ02Ekh
 0d+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796644992; x=1797249792;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jYeLB6+QYQS5tfXYNToMI4fc8E9bNTQ5n57g9yKHZf0=;
 b=jDNMkNW2scdlvV1KxHcYgjsAiB615zrn3DbHt3E6FF2KgJ1ucag3FmxoneWmrc7xL4
 Q49by2oU9bLr2rNC6e/KgYMOIgbaelZuknBmuFxhtW5oRpAUWpAH+zoxsVlKw/P2zGqu
 dy810KlF8317973SekVkdDM/uom745Qv6L41h5IMY8FmL3bVFRlj5Vc6nvgyU4g55kft
 C5sDkt2u0UzouypVqSivZ3Vb9hZqrz3k79wsC9JKbBXb9gFnpR2OGJSVDK3FM87EDQkU
 jTfDVBFzq+cczB1jCi9gU2HuKteNazhI4E6WRNrvmbtMcchUAUv9hsdR0gtNuBbmzLCA
 Cw9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGtnMJDrEEPH/98Cz5tfBEuwSuLZ0JrDBnvpOQ5tsVajWzHCAVaP6jnmybSiVdyoZmjTgetQ8w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGX+9I+15v/m3Z0JBP2iBfN71LepKkpPrlG/yLLyAjdEFI6XfWN
 e983rvfHWv+mWk7h1v5ZmGUGEh1gVU8K8Z6W7FxBlgf5ev/wXXSBvT0nCf9ZWy/4+1GxraeAIec
 /eueXscWMo3tIvyC0+VOqoh6HWJIFi3RbpL2bbIRMQ3EQga1vCN8kkyQzqop4RWxe/BiG4Tg=
X-Gm-Gg: AZFdTZeXOTU3n1OFXVyLv4e6EkaPeY2VD/soH9MWqD6ea0cYqa0e0l4bd496t54m479
 vJVmtOYUXPY4YzLaX64RyO8clPlE6ZdZtRwEnvm1kkmls7/FGWOQ3jg9a+mV734Xb3SfVURSz6Y
 xlehCIuGxHKGT+Z/ckEgyguYPSEo7rN53dhx4zeA1XQz021gth/Q28DyEVjDZ5ykOOWA7uCfz+O
 fia4HG5R+Gdz1XT+pKCPdHqGsRkU1PxbMbdZV+i/hpnHOM2rjOVEdw0UQlDdXwHCJE+LTzJwKr+
 vY9f2KafQXeUfUx2wKQavJplaZRO3VIlUgWw0/ah0QBIxOxRgR10zwxLC+XuARoxbzFpWY419yw
 bB5FUjgFv4RAAmR4jRJCHmaaT5ievCYi4Bm/cOb3976pk4LuP9b7A256eLcg9nHtOWP81bedu1c
 5SydVMRv+1b/PMWPd7jwBcasNGl6ii4mpyGSJojt+Ohy5BlxqueMOCiVfPL1/zRiKmNC4=
X-Received: by 2002:a05:7301:1804:b0:376:203e:7d7b with SMTP id
 5a478bee46e88-38752015b25mr10739510eec.2.1796644992060; 
 Mon, 07 Dec 2026 04:03:12 -0800 (PST)
X-Received: by 2002:a05:7301:1804:b0:376:203e:7d7b with SMTP id
 5a478bee46e88-38752015b25mr10739469eec.2.1796644991358; 
 Mon, 07 Dec 2026 04:03:11 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.03.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:03:10 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 7/9] qcom_defconfig: Enable Shikra clock & USB driver
Date: Mon,  7 Dec 2026 17:32:24 +0530
Message-Id: <20261207120226.3658324-8-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX+yH0M5mfpLMC
 T5xT5g8szbfK91EZnJV3jPVbyFS8M/MWo3RSOA0VHWCMS8bYiUJk/07jx/Iit8bw0MrTi8HBG3A
 5FGMDSOvKPO7qzqcIALjJNKo3khEJh3C9GfK69iQEMMX82D4vvou+kl7+ytNFN4ZStoPnkjovYs
 e0uV2ZjUArU9LyxJmuS5ZYpPftU4gKmfMojpEI7fzONVbTYOdgNO1Lr5Svr1TJqgI8wGYLnv3zn
 H3bNZ9QgreN9LRzTMwA4bGVXvdjdInXhjB9x5YBNo5sLGjXW9i2iYcc2xYlyrK5frjXyMiRxNfG
 hrvyoumBVGzGPScMHXrYHbBK1tosovyGLExMjgMfV0r8RXCSHx5ICu8gjusTqc3f6UTDv38mHTQ
 PCZ+jpv8mgGxi1FNBrBKQh/qzBGRhBaHTxWHurCIOmQ3NqC0q4ecVSZQ5d0Qo3Evkw6gF+YRg4i
 kK+FUQEuNPTIhBB4u1g==
X-Proofpoint-ORIG-GUID: vCvasEOExBBxs6UHKP1xYzekNpz7g6uD
X-Proofpoint-GUID: vCvasEOExBBxs6UHKP1xYzekNpz7g6uD
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a080 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=uqFMpbG4MC8BjM4yXrYA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX7cRC9VN3jiBq
 rFlkLSIVy4cHJohfPBycUnVnMy99DFzvesMXwg8VOEXfKjNs1+Alqgo+8ehPIxxDNqXB/NAFvZT
 ymlvh6MI9yVwN0icoFUYWw43BVUuZjg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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

Enable the Shikra clock & USB driver in Qualcomm defconfig.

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

