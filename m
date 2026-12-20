Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03259606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 11:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JncV0PZb;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ito5OavO;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHIhuz8D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA97860639;
	Sun, 20 Dec 2026 11:36:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i6pSETc__XDi; Sun, 20 Dec 2026 11:36:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1B986063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797766581;
	b=suOqmZfDmLouVdH+pDBas7PuiQ91UlQKmP1gJzzj20tCVJOjRwN6TGavdHA53IjDNaHL
	 YgK8F+az0op4hI69HXa9XA+5vwOUsM+4co+s0T/JkC1Cf3FQXjkXBVpwcVrAhWVm5OrwL
	 iP5qjfvW/Dj0PlfA6qQGsFliD6aBCtmbl+Wb82zgUqcqVYJvs9/hp3X/eXtqYrI4pjEUd
	 oayUi+voPhjApBT/z8Y9lNNRVbetESM+66Z0CM36/ehhm/xshAnSyrrgsmfjIxa4R4wOY
	 zV5ntAMnDB0++1GGDovNIrtwvy38s1qPBupwRjzFD/KibIY4TNW/m9eSlzYJXdduOPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797766581;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=17f/MXsnKJMIlNEpcbaPRpwIqFbk9om+yKJBncWX7JU=;
	b=l+KtSS99eDishxKVCrBktEQ8AC7bP05/F6Dq/iKxi136XV7c8LL9s+FqxlwV2Xxyhv3O
	 uZ6TAsPLty7HERz4UPjzw+qvNSuZ12Ed4WwDoUExAE3gG+prJXjLmdbvaR8EfHCRW/ArM
	 xRkqafw3eXtR18++N2uxbxri7exHpPw3W4NH6ql2zp1ES8gqQBxRO5M0LqnSXdiOANFjf
	 4RdOgHHDvpWfZ3chb5VUyhXU/lmOgwknouhEO0jZE9ch+mDIxc0DAtN5znAOHTGT6Wr07
	 76rCUpUc1Dr8yt4j/3+xb/iHOfzxGipBaKBROCVvM/Gbh3+7OKrMLcc9RdALbjzcJ9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797766581;
	bh=17f/MXsnKJMIlNEpcbaPRpwIqFbk9om+yKJBncWX7JU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JncV0PZbfB/2RtJ4MBXFiQnQbDbPlSaA3FhRXf1xaWgosMmWIWjQ7wAiSKSt4H9AN
	 t73v8AWNZ5G9ok9HEdsduX4vC9Cyg/zjm6l+r5ZeHUYavzdaMtWUpXEN0hCr/SDKdo
	 ml61IB7YI9fTYHKHv+DqS3ZGbMZAn+Cfs2z3WGop8QegflrYHKBm1ioyyhUQJHdb0D
	 23+69aqrtlZc3Cg1VkEFMEotKwcOFu0KmgSM8z8tvPEXy18lekaV1mtgzzyjOmov2y
	 Ri02tyeXNbtdBe+MZkgXSjG55kdWf4+Fa6P5BYnIWj8f5cTYrruLl5lTQt5fev/psj
	 omm3ssoPjcdMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1B986063A;
	Sun, 20 Dec 2026 11:36:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D55A036A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:36:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BAC804070A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:36:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IPKbhyfl9BKr for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 11:36:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 569AD40705
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Ito5OavO; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=PHIhuz8D
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 569AD40705
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:36:17 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9p6cL983219
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 17f/MXsnKJMIlNEpcbaPRpwIqFbk9om+yKJBncWX7JU=; b=Ito5OavOaJDDBQiP
 dIzq5AZjVJaFu1Pg+arZzE7gBctR8kcxQOyD58jIMYPNkCBuW7eEp3CoxYVg43an
 w6GCisEcSk37n5NV3/4b5c5Vy6WtN7dkHKVYBhajuZ6HZ6YzbuQhycXfpS7fB4fk
 wKOEkoNcOzZKXPq2u7ZZsjBOZK4/SUWY3aUMpW4omgygW/gYTYfCKMaeTpEb6VtK
 O1OhHqlFO69hoDWMGzrucBTc7qgIOPbZiqlEACJPl3AfT8T9KYUYHqeuhbr10lmc
 oXN8tkYuMW6Y3+mqSy95Wfw8YMQmA3lHRb3ncX61NVx2Z1p+9shN/r5M8XLZsDVN
 wlLnfQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ujykq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:36:16 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-139b62317d0so3324721c88.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 03:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797766576; x=1798371376;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=17f/MXsnKJMIlNEpcbaPRpwIqFbk9om+yKJBncWX7JU=;
 b=PHIhuz8D4ieslknELnC7WAmsJI0TxOYm+BTtjNDVtIwJpHyDKtPpg3Kfr17LOZz+Xl
 bcgTons5iWfhzJs2kF2x46mbzMwCcWwn+4j9fgB6seqUAM5upQcCXOtCv8Z+wEowCXyl
 3ABjrqVkrYweLPKMlzbopdEdJQB9yD9pwpv+ptTmmNtUJEqZ3ogf/CTgvleaHrkE44XA
 eMH9PFyyWodu+2rl0i22uOW7xL5I3Co59g0qpj349Ny02NGGgfYfvl/DMzrDSd4BNwfV
 AaXwlDC75cdN1niY/hWBKscG4dyFrFql5bwadQZ6/r4baIgK3GbOfKsq59z4a0AZjE1H
 tteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797766576; x=1798371376;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=17f/MXsnKJMIlNEpcbaPRpwIqFbk9om+yKJBncWX7JU=;
 b=TrBx0Zhz+6s2C106DLdnXjSwFNwUDDmnNyQdvsFWOi9FZFZlE2y97pR7B1tY6ZilJo
 KpDKF3qf021DEbMC9Hy1X+Fc8fjwVQp1ZkRIBhFYJQMf3raquny/ShuPiO6jP2F40X8q
 UCkjvQyzY4QeJg6O6ioZTiJDeWbg1+cgzZHdRef5ZO5CiAPSdHA1VcMnOVKwhWiWBDlM
 SrfqPqeTZ4/qH7jFlZlesEJJqOHTX9edVhiRdVrHYGB+zez7Da6y2qTby8eUPSIbLxog
 nFxp0DUPseczh99WcELcm9VtOVcXewiNBW+HJNbyAhoyn8zYuqsJEuOybPC5azj65Xf/
 GS5A==
X-Gm-Message-State: AB4q+uGUmFZp6QH68qXV8s8FyBDxav//+nsqlNITUls26ztXqK4TFX1g
 YekXeiGAXyZUw26oMVyTxK9Yh1hTPdI+Q43HhoHN6TBLrngrbHy5/O89w7294siX5LhaNTACY1g
 hvQkXkXO2mon3BNhzRWrJvZlVGTh+ZGVtgPkJGebxERuXe0w0F1FhP5iJWP4HQlUolvdyjWc=
X-Gm-Gg: AZFdTZc9c7NdOTWOJlvUXXfkCHSBJmXdDuQ0OxX6QBTaWHMxwDln08fSl8625YzuhZL
 1eO+xeBil1AoLSiJ063JWdw+OkL7uINh059PfuWv1qFxU4gXtVupc5qSiOPiDvQuYzhs65J0ydG
 jzj7J4LW8I0CctYMZZFPza5PrQD1eKWul5ysaeojmvykI9lti/Jb4/NpVqv2qh9QNZiQzbSqU1C
 SWGsqt36L2XUhC/oH6qOF7sW0XkiAgJUsRVF2XFGU7sp1Jes6LkeDr6lHshN4E+4MSoQlHUBue3
 VJ+4D3prJCQPMkq4ngGVMwF16F9od7/e88pkmjhgAubpWzMEGk1ijMbK15eKOf3Vczr3vXPg9aA
 X43UnJUSUK7r78z6fDBYGoLqpis1mju7g+JLRKryPKUfDELy4a7jStLnCNMSYlFEpZli0Z9BmmX
 pFjLs+cfiNkO1/YC9Jjw==
X-Received: by 2002:a05:701a:699f:10b0:1b6:2d0a:d745 with SMTP id
 a92af1059eb24-1c1c458b6f8mr3770251c88.30.1797766575515; 
 Sun, 20 Dec 2026 03:36:15 -0800 (PST)
X-Received: by 2002:a05:701a:699f:10b0:1b6:2d0a:d745 with SMTP id
 a92af1059eb24-1c1c458b6f8mr3770232c88.30.1797766575048; 
 Sun, 20 Dec 2026 03:36:15 -0800 (PST)
Received: from [192.168.0.8] ([183.82.177.0]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm14190633c88.13.2026.12.20.03.36.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 20 Dec 2026 03:36:14 -0800 (PST)
Message-ID: <46e26dc6-f1dc-4716-bfd5-41d2caa321bc@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 17:06:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] disk: part_efi: move the backup GPT to the end of the
 disk
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Denis Mukhin <dmukhin@ford.com>, Carlo Caione <ccaione@baylibre.com>,
 Peng Fan <peng.fan@nxp.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
 <20261130-gpt-fit-image-to-disk-v1-1-9de516d88948@oss.qualcomm.com>
 <20261218195658.GA1599652@bill-the-cat>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261218195658.GA1599652@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzMyBTYWx0ZWRfX03iDjv4Xk8hE
 q0E7qEGWkiGSFHtli4LcS5oJCVk+a5hEJj47fylgFKymKecd3EKALlkJqXVs+sTlOO/z7hAoNy0
 5GMa7tVcWsSftYV+VIq4hwRlL+9NT9/32qy8I7qDbh9mhtGUm7IqXMziLkdCtfpmYaYODFSukXW
 RzQIovIX8aMwHps/876oY7oE+dpayzNLVogZ+o4FOdPqMXHkQEa4g/fi22U1XzaJEHqX1hG+fwE
 vuHqIYawjDb65UMbBUdq+J7xEzB9VmKyM+akCpSLavS4Efp7Aqu4HFMlbYps9coWheX6VoPOP8u
 exhVQi3K6UlNBRkz+ZIb6nTj+YVWvJAdaxeVE/AJAVHADVk6RKNeMvmV5HjTinQDx0hP3Q9pXfp
 EHoaLHAnQB0cVuV4zW4lkkyiMHK9TAi3JzItyQ1bjQnk4XQarW7tGIOgOhg1MqbMgx/MsbD7ku7
 YqJjAKotKlr0gl8O/Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzMyBTYWx0ZWRfX2yQG6A8CAmV6
 YBOib80imM70xptGh/KwPJ+CHhH163IpHGIh+Tw70q2dQC2PVbRVyi3KmkmQs0zx0ytqd0HAlGe
 jh0GXZa+Cschx/8plb4N217CmiNI1FQ=
X-Proofpoint-ORIG-GUID: jGaB6WE3Skqri8gz10UF2CXcyoNSgpP9
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27bdb0 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=K3h3iDLSwnZd8vH8KcyijQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7ByO5Vean7h294Kyzm8A:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: jGaB6WE3Skqri8gz10UF2CXcyoNSgpP9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200033
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On 12/19/2026 1:26 AM, Tom Rini wrote:
> On Mon, Nov 30, 2026 at 03:34:47PM +0530, Balaji Selvanathan wrote:
>
>> write_mbr_and_gpt_partitions(), used by "fastboot flash gpt", writes
>> the backup GPT wherever the image's alternate_lba and last_usable_lba
>> point. A GPT image is often generated without knowing the exact size
>> of the disk it is flashed to, so these fields need not match the
>> device. The backup GPT then lands in the middle of the disk, possibly
>> inside a partition, and flashing that partition overwrites it.
>>
>> If alternate_lba is not the last block, move it there and recompute
>> last_usable_lba to end below the backup entry array. Refuse the write
>> if any partition ends past the new last_usable_lba.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>>   disk/part_efi.c | 73 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
>>   include/part.h  |  5 ++++
>>   2 files changed, 77 insertions(+), 1 deletion(-)
> This patch introduces:
> chromebit_mickey chromebook_jerry chromebook_minnie chromebook_speedy) arm-linux-gnueabi-ld
> : warning: /opt/gcc-14.2.0-nolibc/arm-linux-gnueabi/bin/../lib/gcc/arm-linux-gnueabi/14.2.0/l
> ibgcc.a(_udivmoddi4.o) uses 4-byte wchar_t yet the output is to use 2-byte wchar_t; use of wc
> har_t values across objects may fail
>
> Please check in to this and fix, thanks.

Will check this.

Regards,

Balaji

>
