Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B937D606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mgJ5J8wZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jcokR0fx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCh8KCG0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15B12406CA;
	Mon, 30 Nov 2026 16:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CBodcM8NHo7T; Mon, 30 Nov 2026 16:27:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29C09406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796056027;
	b=GdQWqjUj52ljRHCJPrLLyu1R4+kM+OVEwyMvpNsol/e0WF6ZsBtcWI8QzdZ8JCSugdRy
	 gcuAJRh3S26E47vnhs6VzXjQdOnBQQjKbQ6cAHCqC3XZFCWEpUQGkkCgjPw7EivCXBOyb
	 rugT64swPm3zUmuEC/lhWZNg8MJSMdSOtFvTB4TYIsbqc04++o4talApKCCySr0fA+8tR
	 7HyD4cCJHjYbaA2VOyBIl0/RaeubW+1h7OwHSd6O6kD4Qn79N54VAU3DT2Ryw0ebi2e4f
	 b/9WY47EP1T29Dlc9aQAEFvQJvVJUPlyHUN714y0Rs1gbF1/ehZ2JZiS2u4VKXS+dvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796056027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uv8F6g8Wi+AD2ra8d8Tq6LAPgjtKG6pBCrjGoBK0MLs=;
	b=O3nHu7ZaV8QpwKNK/TtP8Rkrf/M0273KoHgdRy6VqBDT8SFJFH5t9YYD5g8dmLqQopgE
	 +tRO63WBAPx34BZX5vI3A3/DwfpRtjBOmZ4RfvA/+ZNy60PnrvIIbskAWx3U/HL9vWDOi
	 B/oPKa8SAsN1WDiWA8SIvQ1oJm6wpvR2HWGWF+ABxuGbouSc2cFTHS4kWsQjpODpN9Spv
	 Y3wQhNnXfDgYyDWRjbIxLqYrAeyDf4/xu48aV6MaPU+OjVvqkRQk+E7MG7aCt82Uh56wl
	 Zg4E9DE2WTPXt315b0TOq6upeYgW6V3Vr7ZSC2joMHIWp9a96Ua/5UftA+7Mlg+oO0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796056027;
	bh=uv8F6g8Wi+AD2ra8d8Tq6LAPgjtKG6pBCrjGoBK0MLs=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mgJ5J8wZeEO3JPtsIQJ5dZ/nTjfmwV5u0uHNqUlehJS1yAWu2PcJFZOv3wkz2qfRW
	 ogNldc/Z0P2Cpv5YCwNWZ/Tf3/L+k+op4taFGFIsD3QQ9gRJY4P5ZZe7z0pYSLWnd9
	 v40weR0V92EpLk7miy4hBGVG6sitH8yJbRALDHyzYSuApWZ+iE+CnMyd1o/xvxdh2j
	 iySD6VzEFswoIY/O6KBMtvTZcNv0NeH2vDJ9U4N/5TYhtCeBw6r2fIqAXvC/6uTBUm
	 7dqTVQwQuZtsCnkDRHIcS2Onnw5LKXiaAcxa8t9ETfN44z8rbyoXbLLEJ9yXqoAyd4
	 3nxQxkjGSvNfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29C09406A8;
	Mon, 30 Nov 2026 16:27:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 141DAA11
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:27:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 054EC80DAF
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xgt81wMUDr2r for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2AD9880DA7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=gopinath.sekar@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=jcokR0fx; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cCh8KCG0
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2AD9880DA7
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:27:02 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFk1Bk3851781
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:27:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uv8F6g8Wi+AD2ra8d8Tq6LAPgjtKG6pBCrjGoBK0MLs=; b=jcokR0fxi2BAvlyY
 k/ZhmFoNR4CPvSVrP98wtqyIU9/GYeH7zsc4ZJlaxYwvZ2YPFzridoivPQa9Tng2
 +t8vwel3AbOb0zQ4LxnlfuRtaMnrLsDSDT8W38P+mpmQmByHc/wRHiGEuOiesm9D
 W+c3//hzz38GADdWvn/xD47JRf17YU65Z56P0oDuS30KtgkJMKUAPSwzZBdeNqCL
 BSo7T325naeKSYx0MP3w5HCujgoVc2w2cMGefBMN9TeRYn+SW6NJiDrlQpvc0vxR
 YbZLP2u6U34TVue7b5S1N0edSnuD4NNGBZnaG8XxZHAZgp2yaULWNMxIIRB4gkU7
 v4BZ2g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpjnr2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:27:01 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3838b531addso988020eec.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796056020; x=1796660820;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uv8F6g8Wi+AD2ra8d8Tq6LAPgjtKG6pBCrjGoBK0MLs=;
 b=cCh8KCG0UgGdBCiha9ZncSUcHZgII3RVIQ6goYFW2aIft68I7wWC1jaQtF78GkIrFw
 PWvPV9xZ7qfRbhcJfQ0bDDvP3bxu/4hpN+vjbZynPQCZlfzAGjp1YbzAaLzjqPtaRGRO
 r6s3pWxz8W5PBQ9/pgVJJwp4Jc+WvK3j7mjzfezwxob7PtOMzVUaIHAMFDgICIXDu6Mh
 Vw8N/RC6mfOC9EcK+2puGEg4gcmyu38rbTGHhMB2YOgSfoqUj5dAeOTX8SB2PCO+Nhi5
 GVYWeZL0WpnKpjxe+RijSLwGCJ0mgJTNDxjBkwV4JfFvQfP1PXxrtPhttqK5aeWD+h99
 eIZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056020; x=1796660820;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uv8F6g8Wi+AD2ra8d8Tq6LAPgjtKG6pBCrjGoBK0MLs=;
 b=xrwTEELf5mL1U4Zt6zwp8W7wm7tjiIm1QEvaKZ7ksB2LztmkngNPm8pKo51lnbBmch
 WPs+E4oXUf6vIf9ForIQgNPVMFP/pBEFwFEWCB6gsetH4JGL++wytka+5gDDzzQy06/+
 Bwvbkmgnd1fFGlhrz3QV95lH/+dtfbMJfyWmdakKOC8O2eh2B17r9qFaI4mAyu4LhZSc
 D3JmmIkE6juN0/uGIoxQIoNqyqx5dz4HtcbcH++yYo4imQuPVVt+4O5nPmbr1dULU8Gu
 YiuV6CfhA9rAZ+gZnjPdc9LugDkqZoQ4oEBTRBQoSw34j7uDS41K03EjTjfjheJX2hfI
 TSTg==
X-Forwarded-Encrypted: i=1;
 AL+hErFqUx0W9soHkw4GYSp9f7LJgACaYNJtU37nYlIv3imPpd6V6ejTTWHllGSaRQOjnV0npd/Couo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9r4kjTqZ3LcFGYxdJGSM29sB5Ip/s8BHPzSZIfE4v7VKLfTuNg
 mOURzh+dS82z3SNG3nXXpTLC49fZV1CyGf7+1p7QGMIBQqxmF91z75AA5ERBYxTakPAqXtpsakZ
 sFTvN6pKbpqmjEw7xpggQvshKgbEEdD8i0BzA1A77crvv0NLoZr8DN2Rt1aw5v3H2AsCqHcxayW
 BTIdQ=
X-Gm-Gg: AZFdTZeWrm5q+Gkhw/TAeDoiF/QPK9T+7KKH/lA0+KSSxPs9aag+VY0vsZSJ722L7eM
 /GzfjyI+n72W7tvoqQa7LmvDPh1ZApRBhQnABMvu1AC8f10Hfr45r31Qyuxfnj1OcDeg6lH7mxV
 x45mcb1RgwYv7OBmbYE1uzsxhA2qvWEhdkpbhJAZ4QLvjOgPVQejPA1CHb8Cj/iijyn3kRatvMj
 LeiuTI0hbnoUNKMUa738hrckUSr9MFVX4FkGp5QpPVAoBoiODfmZpCWJedM6c9YDT0AAeTAU5yq
 rDTB1UI4nm/1PrHdKcl7v3WMtM3BsTXo3zh+DKltzSFHvSm6VgP6j5fEnuqfeuuwMlIqv5J7dVm
 RSzlDUpSbAvf1MDaqFAG6OEf89VJno/WEjcEbGh0K7JnWyGPHrXj4aSOOZoCupD1VmRnm2BqUFv
 /dVJPOjg==
X-Received: by 2002:a05:701b:450e:20b0:1b5:b37f:4934 with SMTP id
 a92af1059eb24-1b5b37f4b87mr4492349c88.0.1796056020026; 
 Mon, 30 Nov 2026 08:27:00 -0800 (PST)
X-Received: by 2002:a05:701b:450e:20b0:1b5:b37f:4934 with SMTP id
 a92af1059eb24-1b5b37f4b87mr4492300c88.0.1796056019303; 
 Mon, 30 Nov 2026 08:26:59 -0800 (PST)
Received: from [192.168.1.3] ([106.219.178.136])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e7f59sm106394487eec.6.2026.11.30.08.26.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:26:58 -0800 (PST)
Message-ID: <e7ae0aa1-e733-47fa-9c27-d1938c67d1f7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:56:53 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] usb: host: load Renesas xHCI firmware from a
 build-time supplied file
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, trini@konsulko.com,
 marek.vasut+usb@mailbox.org, bmeng.cn@gmail.com, iwamatsu@nigauri.org,
 neil.armstrong@linaro.org, jbx6244@gmail.com,
 senthilkumar.l@oss.qualcomm.com, u-boot@lists.u-boot-project.org
References: <20261126062031.3858066-1-aswin.murugan@oss.qualcomm.com>
Content-Language: en-US
From: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
In-Reply-To: <20261126062031.3858066-1-aswin.murugan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: h4812eAVlsJa0M1sqrVON2nuUE8F-nmP
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0da3d5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=jCNHygwvtdUFbBAtyvamYQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=79X7uC7WhxOr5lVwxA4A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX7FPXtWCbk2W6
 RvOhfpcTSDpok2YL6YDzh0c79a1gRxYhg3NicyWZZCWcZrnzqnbAt8VstER0K8zTQKCKgaaQaMR
 tcXOZak9sy5C4ODe7kMME5mjdySZr3U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX2ckSND6R0PFo
 /Qked5OnHEuJPnE6LoAHTuvu7cTrCm0IrtBfedO+JuwCkoQoOBzTrEz0JrS2ZyLINVjBPmRN1LH
 f90GBze1/Jk3UWiXczDAMQ/9edvEFOVlehXPjzduJPjpmUzW5dN/97kWvA2xDkBevRxKDF2vTno
 BECNkvJjK6ou2orjtv94OBNHPrz31aCWNcND7GE5xF//S+C6aCE7PcKH1K9TdFUt/xuzCTePTOt
 BL/CgWd2CmMYqJHR5dezzBDwFAEq5CTld0jCAcyP3plNCmgV6eG7fO3IotR6ISJxqYuNCOk6Dzg
 5hy/qDnUaODSO0rdXpHvgtKCHvB9+Ws8UlOJJO9iEir+dCAE0zVQZNLhW7OeOKqaDpjsK9g83eZ
 U9ozy15BtUNZa1vzWryglcr519WqELydnRcTq1qBHzEhdnbQuGTsyFWLgyyHaGphxi4ra3gfsbs
 D4iuef9LRg6vEmLM9RQ==
X-Proofpoint-GUID: h4812eAVlsJa0M1sqrVON2nuUE8F-nmP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300065
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aswin,

Could see that log_err is used even for info/debug level messages.

On 11/26/2026 11:50 AM, Aswin Murugan wrote:
> From: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
>
> The Renesas uPD720201/uPD720202 PCIe-to-USB3 host controller requires
> firmware to be downloaded over PCI configuration space before it can
> operate as an xHCI host controller.
>
> Add support for supplying the firmware at build time through the
> USB_XHCI_PCI_RENESAS_FW_FILE Kconfig option. The firmware image is
> linked into the U-Boot binary using .incbin and exposed through linker
> symbols for consumption by the xHCI driver.
>
> This ensures the firmware is available before PCI/USB initialization,
> without requiring runtime access to network or storage. On platforms
> such as QCM6490, where the onboard Ethernet interface is connected
> through this controller, the firmware must be available before network
> initialization, enabling network boot use cases.
>
> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> ---
>   drivers/usb/host/Kconfig                    |  24 ++
>   drivers/usb/host/Makefile                   |   7 +
>   drivers/usb/host/xhci-pci-renesas-fw-seed.S |  16 +
>   drivers/usb/host/xhci-pci-renesas.c         | 374 ++++++++++++++++++++
>   include/pci_ids.h                           |   2 +
>   5 files changed, 423 insertions(+)
>   create mode 100644 drivers/usb/host/xhci-pci-renesas-fw-seed.S
>   create mode 100644 drivers/usb/host/xhci-pci-renesas.c
>
> diff --git a/drivers/usb/host/Kconfig b/drivers/usb/host/Kconfig
> index 6bbed9cb513..9c638fc09c3 100644
> --- a/drivers/usb/host/Kconfig
> +++ b/drivers/usb/host/Kconfig
> @@ -102,6 +102,30 @@ config USB_XHCI_PCI
>   	help
>   	  Enables support for the PCI-based xHCI controller.
>   
> +config USB_XHCI_PCI_RENESAS
> +	bool "Renesas uPD720201/uPD720202 PCIe xHCI controller support"
> +	depends on USB_XHCI_PCI
> +	help
> +	  Enables firmware download and xHCI bring-up support for the
> +	  Renesas uPD720201/uPD720202 PCIe-to-USB3 host controller. This
> +	  chip requires a firmware image to be downloaded over PCI
> +	  configuration space before it functions as a standard xHCI
> +	  controller.
> +
> +if USB_XHCI_PCI_RENESAS
> +
> +config USB_XHCI_PCI_RENESAS_FW_FILE
> +	string "File with the Renesas uPD720201/uPD720202 firmware image"
> +	depends on !COMPILE_TEST
> +	default "renesas_usb_fw.mem"
> +	help
> +	  File with the Renesas uPD720201/uPD720202 firmware image, obtained
> +	  separately. This file is linked into the U-Boot binary at build
> +	  time. If a relative file path is used, it is relative to the
> +	  source directory.
> +
> +endif
> +
>   config USB_XHCI_RCAR
>   	bool "Renesas R-Car USB 3.0 support"
>   	default y
> diff --git a/drivers/usb/host/Makefile b/drivers/usb/host/Makefile
> index 9cac53f07c7..ec00ae333ba 100644
> --- a/drivers/usb/host/Makefile
> +++ b/drivers/usb/host/Makefile
> @@ -53,8 +53,15 @@ obj-$(CONFIG_USB_XHCI_MVEBU) += xhci-mvebu.o
>   obj-$(CONFIG_USB_XHCI_GENERIC) += xhci-generic.o
>   obj-$(CONFIG_USB_XHCI_OMAP) += xhci-omap.o
>   obj-$(CONFIG_USB_XHCI_PCI) += xhci-pci.o
> +obj-$(CONFIG_USB_XHCI_PCI_RENESAS) += xhci-pci-renesas.o xhci-pci-renesas-fw-seed.o
>   obj-$(CONFIG_USB_XHCI_RCAR) += xhci-rcar.o
>   obj-$(CONFIG_USB_XHCI_OCTEON) += dwc3-octeon-glue.o
>   
> +TMP_RENESAS_XHCI_FW := $(subst $\",,$(CONFIG_USB_XHCI_PCI_RENESAS_FW_FILE))
> +RENESAS_XHCI_FW_SEED_FILE := $(if $(filter /% ,$(TMP_RENESAS_XHCI_FW)) \
> +  ,$(TMP_RENESAS_XHCI_FW),$(srctree)/$(TMP_RENESAS_XHCI_FW))
> +AFLAGS_xhci-pci-renesas-fw-seed.o := -DRENESAS_XHCI_FW_SEED_FILE=\"$(RENESAS_XHCI_FW_SEED_FILE)\"
> +$(obj)/xhci-pci-renesas-fw-seed.o: $(RENESAS_XHCI_FW_SEED_FILE)
> +
>   # designware
>   obj-$(CONFIG_USB_DWC2) += dwc2.o
> diff --git a/drivers/usb/host/xhci-pci-renesas-fw-seed.S b/drivers/usb/host/xhci-pci-renesas-fw-seed.S
> new file mode 100644
> index 00000000000..bfeb73a0506
> --- /dev/null
> +++ b/drivers/usb/host/xhci-pci-renesas-fw-seed.S
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Renesas uPD720201/uPD720202 xHCI controller firmware, linked in from a
> + * file supplied at build time via CONFIG_USB_XHCI_PCI_RENESAS_FW_FILE.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. All rights reserved.
> + */
> +
> +.section .rodata.renesas_xhci_fw.init,"a"
> +.balign 16
> +.global __renesas_xhci_fw_begin
> +__renesas_xhci_fw_begin:
> +.incbin RENESAS_XHCI_FW_SEED_FILE
> +.global __renesas_xhci_fw_end
> +__renesas_xhci_fw_end:
> +.balign 16
> diff --git a/drivers/usb/host/xhci-pci-renesas.c b/drivers/usb/host/xhci-pci-renesas.c
> new file mode 100644
> index 00000000000..5ed859a353e
> --- /dev/null
> +++ b/drivers/usb/host/xhci-pci-renesas.c
> @@ -0,0 +1,374 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Renesas uPD720201/uPD720202 PCIe xHCI controller driver.
> + *
> + * This controller has no firmware in ROM; a firmware image must be
> + * downloaded over PCI configuration space before the device behaves as a
> + * standard xHCI host controller. Ported from the Linux kernel driver
> + * xhci-pci-renesas.c
> + *
> + * The firmware image is supplied at build time via
> + * CONFIG_USB_XHCI_PCI_RENESAS_FW_FILE and linked directly into the
> + * U-Boot binary by xhci-pci-renesas-fw-seed.S, since on boards where
> + * Ethernet is itself a USB-attached device behind this controller,
> + * USB must already be functional before any storage or network path
> + * exists to load firmware from at runtime.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. All rights reserved.
> + */
> +
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <init.h>
> +#include <log.h>
> +#include <pci.h>
> +#include <pci_ids.h>
> +#include <reset.h>
> +#include <time.h>
> +#include <usb.h>
> +#include <linux/bitops.h>
> +#include <linux/delay.h>
> +#include <usb/xhci.h>
> +
> +extern char __renesas_xhci_fw_begin[];
> +extern char __renesas_xhci_fw_end[];
> +
> +#define RENESAS_FW_VERSION		0x6c
> +#define RENESAS_FW_VERSION_FIELD	GENMASK(23, 7)
> +#define RENESAS_FW_VERSION_OFFSET	8
> +
> +#define RENESAS_FW_STATUS		0xf4
> +#define RENESAS_FW_STATUS_DOWNLOAD_ENABLE	BIT(0)
> +#define RENESAS_FW_STATUS_LOCK			BIT(1)
> +#define RENESAS_FW_STATUS_RESULT		GENMASK(6, 4)
> +#define RENESAS_FW_STATUS_INVALID		0
> +#define RENESAS_FW_STATUS_SUCCESS		BIT(4)
> +#define RENESAS_FW_STATUS_ERROR		BIT(5)
> +
> +#define RENESAS_FW_STATUS_MSB		0xf5
> +#define RENESAS_FW_STATUS_SET_DATA0	BIT(0)
> +#define RENESAS_FW_STATUS_SET_DATA1	BIT(1)
> +
> +#define RENESAS_DATA0			0xf8
> +#define RENESAS_DATA1			0xfc
> +
> +/* Firmware header, per Renesas datasheet R19UH0078EJ0500 Rev.5.00 6.3 */
> +#define RENESAS_FW_MIN_SIZE		0x1000
> +#define RENESAS_FW_MAX_SIZE		0x10000
> +#define RENESAS_FW_MAGIC		0x55aa
> +
> +#define RENESAS_RETRY			50000	/* * 10us ~= 500ms */
> +#define RENESAS_DELAY_US		10
> +
> +struct xhci_pci_renesas_plat {
> +	struct reset_ctl reset;
> +};
> +
> +/*
> + * renesas_fw_verify() - sanity-check the embedded firmware header
> + *
> + * @data: firmware image, treated as an array of 32-bit little-endian words
> + * @size: firmware image size in bytes
> + */
> +static int renesas_fw_verify(const u32 *data, size_t size)
> +{
> +	const u8 *fw_data = (const u8 *)data;
> +	u16 fw_version_pointer;
> +
> +	if (size < RENESAS_FW_MIN_SIZE || size >= RENESAS_FW_MAX_SIZE) {
> +		log_err("renesas xhci: bad firmware size %zu\n", size);
> +		return -EINVAL;
> +	}
> +
> +	if (get_unaligned_le16(fw_data) != RENESAS_FW_MAGIC) {
> +		log_err("renesas xhci: bad firmware magic\n");
> +		return -EINVAL;
> +	}
> +
> +	fw_version_pointer = get_unaligned_le16(fw_data + 4);
> +	if (fw_version_pointer + 2 >= size) {
> +		log_err("renesas xhci: bad firmware version pointer\n");
> +		return -EINVAL;
> +	}
> +
> +	log_err("renesas xhci: firmware version %02x.%02x\n",
> +		fw_data[fw_version_pointer + 1], fw_data[fw_version_pointer]);
Should this be changed as log_info()/log_debug() this doesn't seem to be 
error log.
> +
> +	return 0;
> +}
> +
> +/*
> + * renesas_fw_check_running() - check whether firmware is already loaded
> + *
> + * Return: 0 if firmware is already loaded and running, 1 if firmware needs
> + * to be downloaded, or a negative error code on unrecoverable failure.
> + */
> +static int renesas_fw_check_running(struct udevice *dev)
> +{
> +	u8 fw_status;
> +	int ret;
> +
> +	ret = dm_pci_read_config8(dev, RENESAS_FW_STATUS, &fw_status);
> +	if (ret)
> +		return ret;
> +
> +	if (fw_status & RENESAS_FW_STATUS_LOCK) {
> +		if (fw_status & RENESAS_FW_STATUS_SUCCESS)
> +			return 0;
> +
> +		dev_err(dev, "renesas xhci: firmware lock set without success\n");
> +		return -EIO;
> +	}
> +
> +	if (fw_status & RENESAS_FW_STATUS_DOWNLOAD_ENABLE) {
> +		dev_err(dev, "renesas xhci: firmware download left enabled\n");
> +		return -EIO;
> +	}
> +
> +	switch (fw_status & RENESAS_FW_STATUS_RESULT) {
> +	case RENESAS_FW_STATUS_INVALID:
> +		return 1;
> +	case RENESAS_FW_STATUS_SUCCESS:
> +		return 0;
> +	case RENESAS_FW_STATUS_ERROR:
> +		return -ENODEV;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +/*
> + * renesas_fw_download_word() - transfer a single 32-bit firmware word
> + *
> + * @step: word index into the firmware image; even steps go to DATA0, odd
> + * steps go to DATA1, per the controller's 64-bit "row" mailbox layout.
> + */
> +static int renesas_fw_download_word(struct udevice *dev, u32 word, size_t step)
> +{
> +	bool data1 = step & 1;
> +	u8 status_bit = data1 ? RENESAS_FW_STATUS_SET_DATA1 :
> +				 RENESAS_FW_STATUS_SET_DATA0;
> +	u8 fw_status;
> +	int ret, i;
> +
> +	for (i = 0; i < RENESAS_RETRY; i++) {
> +		ret = dm_pci_read_config8(dev, RENESAS_FW_STATUS_MSB, &fw_status);
> +		if (ret)
> +			return ret;
> +		if (!(fw_status & status_bit))
> +			break;
> +		udelay(RENESAS_DELAY_US);
> +	}
> +	if (i == RENESAS_RETRY)
> +		return -ETIMEDOUT;
> +
> +	ret = dm_pci_write_config32(dev, data1 ? RENESAS_DATA1 : RENESAS_DATA0,
> +				    word);
> +	if (ret)
> +		return ret;
> +	udelay(100);
> +
> +	return dm_pci_write_config8(dev, RENESAS_FW_STATUS_MSB, status_bit);
> +}
> +
> +/*
> + * renesas_fw_download() - download firmware into the controller's internal
> + * RAM over PCI configuration space
> + */
> +static int renesas_fw_download(struct udevice *dev, const u32 *fw_data,
> +			       size_t fw_size)
> +{
> +	u8 fw_status;
> +	int ret, i;
> +	size_t words = fw_size / 4;
> +
> +	ret = dm_pci_write_config8(dev, RENESAS_FW_STATUS,
> +				   RENESAS_FW_STATUS_DOWNLOAD_ENABLE);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < words; i++) {
> +		ret = renesas_fw_download_word(dev, fw_data[i], i);
> +		if (ret) {
> +			dev_err(dev, "renesas xhci: download failed at word %d/%zu (%d)\n",
> +				i, words, ret);
> +			return ret;
> +		}
> +	}
> +
> +	for (i = 0; i < RENESAS_RETRY; i++) {
> +		ret = dm_pci_read_config8(dev, RENESAS_FW_STATUS_MSB, &fw_status);
> +		if (ret)
> +			return ret;
> +		if (!(fw_status & (RENESAS_FW_STATUS_SET_DATA0 |
> +				    RENESAS_FW_STATUS_SET_DATA1)))
> +			break;
> +		udelay(RENESAS_DELAY_US);
> +	}
> +	if (i == RENESAS_RETRY)
> +		dev_warn(dev, "renesas xhci: timeout waiting for final word ack\n");
> +
> +	ret = dm_pci_write_config8(dev, RENESAS_FW_STATUS, 0);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < RENESAS_RETRY; i++) {
> +		ret = dm_pci_read_config8(dev, RENESAS_FW_STATUS, &fw_status);
> +		if (ret)
> +			return ret;
> +		if (fw_status & RENESAS_FW_STATUS_SUCCESS)
> +			break;
> +		if (fw_status & RENESAS_FW_STATUS_ERROR) {
> +			dev_err(dev, "renesas xhci: firmware download error\n");
> +			return -EIO;
> +		}
> +		udelay(RENESAS_DELAY_US);
> +	}
> +	if (i == RENESAS_RETRY) {
> +		dev_err(dev, "renesas xhci: timeout waiting for download result\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	log_err("renesas xhci: firmware download succeeded\n");
same here too log_info/log_debug
> +	return 0;
> +}
> +
> +static int renesas_xhci_check_request_fw(struct udevice *dev)
> +{
> +	size_t fw_size = __renesas_xhci_fw_end - __renesas_xhci_fw_begin;
> +	const u32 *fw_data = (const u32 *)__renesas_xhci_fw_begin;
> +	int ret;
> +
> +	ret = renesas_fw_check_running(dev);
> +	if (ret <= 0)
> +		return ret;
> +
> +	ret = renesas_fw_verify(fw_data, fw_size);
> +	if (ret)
> +		return ret;
> +
> +	log_err("renesas xhci: firmware not running, downloading\n");
log_info/debug
> +	return renesas_fw_download(dev, fw_data, fw_size);
> +}
> +
> +static int xhci_pci_renesas_init(struct udevice *dev,
> +				 struct xhci_hccr **ret_hccr,
> +				 struct xhci_hcor **ret_hcor)
> +{
> +	struct xhci_hccr *hccr;
> +	struct xhci_hcor *hcor;
> +	u32 cmd;
> +
> +	hccr = (struct xhci_hccr *)dm_pci_map_bar(dev, PCI_BASE_ADDRESS_0, 0,
> +						   0, PCI_REGION_TYPE,
> +						   PCI_REGION_MEM);
> +	if (!hccr) {
> +		dev_err(dev, "renesas xhci: cannot map PCI mem bar\n");
> +		return -EIO;
> +	}
> +
> +	hcor = (struct xhci_hcor *)((uintptr_t)hccr +
> +			HC_LENGTH(xhci_readl(&hccr->cr_capbase)));
> +
> +	log_err("renesas xhci: hccr %p hcor %p\n", hccr, hcor);
> +
> +	*ret_hccr = hccr;
> +	*ret_hcor = hcor;
> +
> +	dm_pci_read_config32(dev, PCI_COMMAND, &cmd);
> +	cmd |= PCI_COMMAND_MASTER;
> +	dm_pci_write_config32(dev, PCI_COMMAND, cmd);
> +
> +	return 0;
> +}
> +
> +static int xhci_pci_renesas_probe(struct udevice *dev)
> +{
> +	struct xhci_pci_renesas_plat *plat = dev_get_plat(dev);
> +	struct xhci_ctrl *ctrl = dev_get_priv(dev);
> +	struct xhci_hccr *hccr;
> +	struct xhci_hcor *hcor;
> +	int ret;
> +
> +	ret = reset_get_by_index(dev, 0, &plat->reset);
> +	if (ret && ret != -ENOENT && ret != -ENOTSUPP) {
> +		dev_err(dev, "renesas xhci: failed to get reset\n");
> +		return ret;
> +	}
> +
> +	if (reset_valid(&plat->reset)) {
> +		ret = reset_assert(&plat->reset);
> +		if (ret)
> +			goto err_reset;
> +
> +		ret = reset_deassert(&plat->reset);
> +		if (ret)
> +			goto err_reset;
> +	}
> +
> +	ret = renesas_xhci_check_request_fw(dev);
> +	if (ret) {
> +		dev_err(dev, "renesas xhci: firmware bring-up failed (%d)\n", ret);
> +		goto err_reset;
> +	}
> +
> +	/*
> +	 * Settle time between firmware-download-success and first MMIO/xHCI
> +	 * touch. The Renesas on-chip CPU needs time to finish booting into
> +	 * xHCI mode after FW_STATUS reports SUCCESS.
> +	 */
> +	mdelay(100);
> +
> +	ret = xhci_pci_renesas_init(dev, &hccr, &hcor);
> +	if (ret)
> +		goto err_reset;
> +
> +	ret = xhci_register(dev, hccr, hcor);
> +	if (ret)
> +		goto err_reset;
> +
> +	return 0;
> +
> +err_reset:
> +	if (reset_valid(&plat->reset))
> +		reset_free(&plat->reset);
> +
> +	return ret;
> +}
> +
> +static int xhci_pci_renesas_remove(struct udevice *dev)
> +{
> +	struct xhci_pci_renesas_plat *plat = dev_get_plat(dev);
> +
> +	xhci_deregister(dev);
> +	if (reset_valid(&plat->reset))
> +		reset_free(&plat->reset);
> +
> +	return 0;
> +}
> +
> +/*
> + * pci_find_and_bind_driver() binds the first alphabetically-sorted driver
> + * whose pci_device_id table matches. The uPD720201 reports a standard xHCI
> + * class code even before firmware loads, matching generic xhci-pci.c's
> + * wildcard too, so "renesas_xhci_pci" relies on sorting before "xhci_pci" -
> + * do not rename without re-verifying bind order on hardware.
> + */
> +U_BOOT_DRIVER(renesas_xhci_pci) = {
> +	.name	= "renesas_xhci_pci",
> +	.id	= UCLASS_USB,
> +	.probe = xhci_pci_renesas_probe,
> +	.remove	= xhci_pci_renesas_remove,
> +	.ops	= &xhci_usb_ops,
> +	.plat_auto	= sizeof(struct xhci_pci_renesas_plat),
> +	.priv_auto	= sizeof(struct xhci_ctrl),
> +	.flags	= DM_FLAG_OS_PREPARE | DM_FLAG_ALLOC_PRIV_DMA,
> +};
> +
> +static struct pci_device_id xhci_pci_renesas_supported[] = {
> +	{ PCI_DEVICE(PCI_VENDOR_ID_RENESAS, PCI_DEVICE_ID_RENESAS_UPD720201) },
> +	{ PCI_DEVICE(PCI_VENDOR_ID_RENESAS, PCI_DEVICE_ID_RENESAS_UPD720202) },
> +	{},
> +};
> +
> +U_BOOT_PCI_DEVICE(renesas_xhci_pci, xhci_pci_renesas_supported);
> diff --git a/include/pci_ids.h b/include/pci_ids.h
> index cfff275daba..3ccb76fc3ff 100644
> --- a/include/pci_ids.h
> +++ b/include/pci_ids.h
> @@ -2443,6 +2443,8 @@
>   #define PCI_DEVICE_ID_RENESAS_SH7763	0x0004
>   #define PCI_DEVICE_ID_RENESAS_SH7785	0x0007
>   #define PCI_DEVICE_ID_RENESAS_SH7786	0x0010
> +#define PCI_DEVICE_ID_RENESAS_UPD720201	0x0014
> +#define PCI_DEVICE_ID_RENESAS_UPD720202	0x0015
>   
>   #define PCI_VENDOR_ID_SOLARFLARE	0x1924
>   #define PCI_DEVICE_ID_SOLARFLARE_SFC4000A_0	0x0703

Thanks,

Gopinath

