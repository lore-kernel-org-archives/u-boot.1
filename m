Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB630606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i+MtkK6b;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PrCFMS5L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GENno6/n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A264809CA;
	Wed, 23 Dec 2026 11:43:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7oP04toN2BG; Wed, 23 Dec 2026 11:42:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D56A80A4A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026179;
	b=nOXz5Azl6Rr6ZveTSgDOQCqZtIlwFftpxV4T9CJUSfgLOSdIy7cl598uhAX75haroyoV
	 EZFPLffpJHjY+GAI9Vx2ZY86TlFryLuZjur1NU2D5VLUf9QjnK3OFZ5pkoLaydXzKwaAp
	 eDkTdQ3MdMgTtQcDIwsEamRroVrfs3CdYfy4n74+fKx5mRj5YdiOAXYIn83r/I+rl9MSD
	 O+yuTuGBG6FdquHaV6AZVxhdXY5TZ+4HimoUeywEuvRGl8nOWFkw3TK8Js5fisAatniOI
	 iuOpK0UgEN5jl3OqxbDuyxpsWK+jRDO6fDVknKqYnZsHqPCTLkiPcCcrmJhHgwO2vVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lwUy0Nl86kpwlD8v8KuBpIRL6Cw30yOXRf1X5cF77W8=;
	b=o6ebl9UUgc4xFZcOxKXqvbGDzKk8S9+MX8IpcyZR14cDBL1Su6k+Zwq7+jatDkuA156B
	 oG+HU8LeSFcsX9lioU0B8eDThhhLxA8SybV2eB7Qu85bpXCKC5jGuQvLLrWGyn86B2MiC
	 0sgogsIKGTxPjLJDx+NZUYzOLV4dKj/WC/ZQgQdCGVRT8VFDD/6TWpNDU0FUBjQqnnFzP
	 NmdC32K4JoQpRDbmYMAVhb3Ll4n/nUt96JyTyx6ShCZ2au8bdxVi1pYFXRLcVxvk87E1K
	 kflzkmMubGqkBPLybNmJ+1UAHIINBBxg8F+GF6MeRUr7glPJ9ioTu2eXw2u9mq8EO3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798026179;
	bh=lwUy0Nl86kpwlD8v8KuBpIRL6Cw30yOXRf1X5cF77W8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i+MtkK6b04aNSCSYevSRwH7+3cuYIkL0kY8jyev6g2u/ms8JW9Q2/fF3Xq8a5FUJI
	 FElmoEveS27x57bGhp4RTou/RQ7REyjarGAXX3D7KWCPfHWOajPhEYrxSTCLlu2upc
	 3kx30TajFHWcqzLvH3SR2i5913KdmldVB7utGyccKQQvNJNl5AWACQJcfVFIasbPsq
	 RYuq6CJse6PoiUjPN47h+m5e2bmc8OyfczzIWV2x5sMdWkCFMvMKVRJ/Ve6O+b/GOd
	 BM+Vj+AkyIqhRukfFthGwz/N1ru22j8adJBbB0kI/k07p2ckZRrPtrmwF3MpEsu+Sc
	 1y+D9Cw4YqPYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D56A80A4A;
	Wed, 23 Dec 2026 11:42:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EB2092F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:42:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC3E2401B9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jsg7-nSyv81O for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:42:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 787DD40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=varadarajan.narayanan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=PrCFMS5L; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=GENno6/n
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 787DD40120
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:42:55 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNBScFn2120838
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=lwUy0Nl86kpwlD8v8KuBpIRL
 6Cw30yOXRf1X5cF77W8=; b=PrCFMS5LXGVYX5XosHX0/+hFPnFKn11Aa1gzyI9y
 YMUGWY4+pYNKXgV3EQ+PQ86U83viPqC120ozhA1oLhnfg/0bwRTCHOGGeZuYQ3PD
 KTUq2Kdl/KHIVaSUj9VW7HvInYsfT8HX7vVIlHlR/HCccfiUjDz8OlTmoXWMMR8y
 K9tWyX0vGUC6gz69beOCmN/1ldSVkU2c95v8qfNPHO2yYEMBcofUYVBZjR2/sf8P
 2e6yI4ZiotRqWnym2IUoPvF7PsRfxKL4agBO1qUGdLbRh3Vax4/9kyjdeSAFyKVj
 INGwYGylEjh9QicT8suYRb76ClK2Qkg6wc6Qva5O1hIxoQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax8gx0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:42:54 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f5190fso846367c88.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798026174; x=1798630974;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lwUy0Nl86kpwlD8v8KuBpIRL6Cw30yOXRf1X5cF77W8=;
 b=GENno6/ngwRnefGYBp2UbWxhpQjUf+pK4Clyz5exgeMcQ9aY8cOXLe/FZw7OcnLgNC
 1yMN/h6FMH1ageNqezrZsFLFOAw+PMw3fKp+hyzuOmsITq5L5LpN8Z/sXWWCXkTuk4Dg
 pKByHEyBB3FXC7gIzVLJIeYMOFYQnVCr6I9W1ikbmll9GnBhuz5KGBGE4HMJIdvFkqia
 TmQoeOlB6jy8k6Eyjlrt+RtC/8kJfpsae/B8HkoE9q6OeGRJu1YGxJCN8aeI79n/jq3R
 0f9TEC4d0clLqdOaAKmLHeau/StVySX9eLPILUkEopeAV5psbv24L01cHk5bDBNY8E6H
 OqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026174; x=1798630974;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lwUy0Nl86kpwlD8v8KuBpIRL6Cw30yOXRf1X5cF77W8=;
 b=KUIt5t4nJ6m3uWnWeXE8C9QevvCjG/GMUWGXawwVEnf7cjMNITJwRVxuzV/CgAMkzh
 /d3gWaM2zwbB37JYjlxktKkuUhZFzgWCYuscsBhFXXMpPG9jfEoxQN0bStaF3gm0Y77N
 MEzcBO8g9ig2g0H2/k8M4pMysY22Fe87hXAPLAxmVPP0qZrVpeKQsVSxtKR094ApqkYC
 r0XQeBXeLu0v16NyrSSZw9vkgxKkNJwtSrROI3tQFSiZo9pNRsLP4pVVVxbx2Rv4P9lO
 k+qT3Zq+km+WmrdGliY+NePdjlbrKXQUhHuMOw7CNJ1Z0ICBEFEGec+6hEhlglS1yoRW
 xdYw==
X-Forwarded-Encrypted: i=1;
 AL+hErGC6KwjO21+ppHsG+KkvqmCifmHLJgdoQ6T3zo14c3+NYmtRIwAVhWBXk9RvQg54bIZQpZfw+E=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFd2KaTpV1lXHZCEZ+yye91/RtWGSUlThVWziw/HCRUZsj5+WPO
 vnLdrmvkGYuurKOscKn+fJikTlbiIKO9Vctt2uq4KD/zgdAFzYa7rAAakdVeIMwPNOBaQFCQfHS
 AbIgJNsBJ1WUQXG7MqtflqIMAxS7C2lEeD32b61PNZOsGE/7j2JvkmYEs3kU05pR5QtPlmA1KjS
 0qDs0=
X-Gm-Gg: AZFdTZfW3S3azINVuPAQYMnM4S942cGIscn080pcM37I5ew7WrbeaRz3c72vc/gS7nD
 FMcXWtiHh3a8XrGQPO31Yj/bcOF+dpiKNt+Ni6KjZaezhkBWgsKBNg9VCwSR1eaZ9+WFut04jmf
 +o+VlSfoMPkaRf8s6/0vn6kcS0Hjnu0pFkN4voQdr9w7ClTeEJMpXJUbNuUyklLJZCs03ojBpZW
 ioROCWEAY2CzTMYG7gGixjF2pJA0q5yqoVlOWf6L51BaOCs/TvPi5QDCMl5TwOFN/2JWYDGoEFN
 W2Igbx8dPSJWcne2DkgweHxVKEXKYX8OtzY9T0RnY1l0E0wBc36D77CUfujh8HKxlfZ65BjVqP+
 TWQG8tmpDpyqFx41QxucV2qC9olo3yEBx4mdcogRmZhLcjnIbOM94LFFqWCrmfjg1bsXbVRn6sm
 FwhDT89zXDoFTYFTS15lBQ2B4GAvxKSINoCaPTpQ6RHPIHn+GR7dIX8+FhsKjIzHbGYy+L5XX+8
 r6+lcqVnuqeBmhtNA==
X-Received: by 2002:a05:7022:b055:10b0:1c7:592a:5085 with SMTP id
 a92af1059eb24-1c9b7bc84aemr4698544c88.29.1798026173625; 
 Wed, 23 Dec 2026 03:42:53 -0800 (PST)
X-Received: by 2002:a05:7022:b055:10b0:1c7:592a:5085 with SMTP id
 a92af1059eb24-1c9b7bc84aemr4698526c88.29.1798026173077; 
 Wed, 23 Dec 2026 03:42:53 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c49572fea9sm30535605c88.4.2026.12.23.03.42.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:42:52 -0800 (PST)
Date: Wed, 23 Dec 2026 17:12:47 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: Re: [PATCH v5 4/4] tools: qcom: mkmbn: Add support to create multi-elf
Message-ID: <ayuzt/uSsCMiVISY@hu-varada-blr.qualcomm.com>
References: <20261124-ipq5210-v5-0-b509d2b05180@oss.qualcomm.com>
 <20261124-ipq5210-v5-4-b509d2b05180@oss.qualcomm.com>
 <179749498246.26825.6389020635877714226.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179749498246.26825.6389020635877714226.b4-review@b4>
X-Proofpoint-GUID: 0FxaAL-w4dThhbmaqWQvuXZO8YK0ea0Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX+/x0yY4OSlCk
 CgHhbekmv0KqRTuaD3aisX1G15w+LLRcEpaIMWU0GZiRcQoBaLaCWHrXagoUzhPXHeCord1EYW/
 OiRhx4tvR0OzGpq4OGzL19exICGW6ko=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2bb3be cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=HRzCOYRm4_8W5ByM6LUA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: 0FxaAL-w4dThhbmaqWQvuXZO8YK0ea0Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX9tWNmFjzoEwY
 gwHpfwA3vWG9tWINVeYTJGR8cgfMqME503D1AT1URG/CT4rReLMXo/ZoEeqPMM8Qgw9e4iL8Hyc
 UEoSi9TTEfv0dEqjdZC2rgKODxoy/+UPkSBE/nDPkgpTzmFFd10/EIRqIvjFio6MEPwWi2fmEgr
 +afdW/OO8HeUsXi80ZQpUZE9CmEwlsTEoxAdhSDq98jWUhIqv/AT3EKkMJpxf0x5EiOSEyZwj4r
 LhhSJ199sU/SWDwdVvdzY6+zlofqxfIZYrRyecLyw5pRWhIlfKUhkJOcnsEb0YF9R9nCV4YCgn0
 2xbb9smQxus/8v5++dZNcYvAcD4U81zGiAJNJ6SxS6pF3ed/UB+qvVSvSXXYOx0m3u/MaxtUNmt
 7n/ZCCPlfmNgxO9Ir+GZIo8FYWxzWSOW+wBXx2yfBZuCGwFJUX/pKfopDnOv4kfAXc2KsrExHou
 UFjjzWvPHqlA0KPxMXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230044
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:39:42PM +0530, Sumit Garg wrote:
> > Modify the 'bin' argument to take either a single file to convert to MBN,
> > or a list of files to be combined to create a multi-elf expected by the
> > boot rom.
> >
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> >
> > diff --git a/tools/qcom/mkmbn/mkmbn.py b/tools/qcom/mkmbn/mkmbn.py
> > index da4d45b600a..7afaa463d87 100755
> > --- a/tools/qcom/mkmbn/mkmbn.py
> > +++ b/tools/qcom/mkmbn/mkmbn.py
> > @@ -110,14 +110,32 @@ parser.add_argument(
> >      "-v", dest="verbose", action="store_true", default=False, help="Verbose"
> >  )
> >  parser.add_argument(
> > -    "bin", type=argparse.FileType("rb"), help="Binary to embed (e.g. u-boot.bin)"
> > +    "bin", nargs = '+', type=argparse.FileType("rb"),
> > +    help="One or more binaries to embed (e.g. u-boot.bin) or create multi-elf"
> >  )
> >  args = parser.parse_args()
> >  verbose = args.verbose
> >
> > +if (len(args.bin) > 1):		# Create multi-elf
>
> This just concatenates the input files, there's nothing MBN or ELF specific about it.
> Is there any value add to do this in mkmbn.py rather than simply a cat in the Makefile
> rule that needs it?

Was not sure if this would suffice for future SoCs also. So having it here.

-Varada
