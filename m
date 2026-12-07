Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC90B606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 09:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LGsgX7Uu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YD+Oun6z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K3fb9exA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAA024069C;
	Mon,  7 Dec 2026 09:51:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 778_g79q6Gre; Mon,  7 Dec 2026 09:51:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D98844068E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796637072;
	b=hRAcOv7I2JGIs4UpwiQrJtAlOSgYAwaNzQXEfySSYUghqNxmxvBW2zL9JiaiU+xd8+l2
	 s2KnGEuoXCGM9Bj3wcHe/k687I2pM0PtRyAy4NuXxz87eEggK2MICTzVcEVrxTpBkqGel
	 Rc2+job4oP9UsBa6XVzpRCdLSuO5mjExsGi5RB9D8MtvPXGa+YFyCgW9SEDcXcAOG0pP/
	 Fm0TaQNGXewLzGv6IcHaw0D7EYjagtFG0+RB3dHoM3T14japJ/x7W3DjrUFfLXZ/nFBJ5
	 seP/u0VKl8Eqm1++Gc8HcLhMddaaH1oH0tlYOnZvMao7BAbXnyAknaLrONdm3NIyT8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xqXsmNqt7jXgytcTufvosR9B1jg0w0+Wk73daV5B0ds=;
	b=lPx+ajR2DrGhf2wdX8Jx5yNMRwxlmfNEaOC0xJ/jxNJEZxpEDtMn1XQ8MOZM7MS6PYzY
	 v/2aOt/kDD7Zd+yLb8yGS9p6cscd5EQ2gsPQByQaZslDIJKROzgF0XVyck2Vj6ec5oJ37
	 N+3BdeOnxrzs9OOxWzl08oazI1GMeI0WRkCl34sRDbM+f6cRyn6h4SnP0DioHuJdsGkhA
	 IJdPtNgavtKQddJVWgrb+AgHU0oM2QU6p6Jck5PPn7LR2lFUUrhwmCzcElsShAsWOpp6d
	 T+V4v/g9K6888gb2QIMj34ueUXuX6q4HhQzFxP0kIdIbgg3bOAqhWzpQMlFJC3/miVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796637072;
	bh=xqXsmNqt7jXgytcTufvosR9B1jg0w0+Wk73daV5B0ds=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LGsgX7UuoPOFfgutogQcUVl798OyVybIVXdXaeeWFODJr4yDnstLCFfIxQKca1CPY
	 t6sikHWtodqDP0O3DgEYJ1MylZkZGXyEq/T3tIWBeQ3VqEegn3dLyDRyhbUUSUcs71
	 3cHLMt5VY+o1zilqU3NsZOEhCkjNmNfrXQMcAf8aKCmhGKRiGaUKEZboexgG6HVjmz
	 Wm0eFk2TAdpj3RKHcrU2EKBpsU6Q6GYiQ31iBhiq7utEm+R0yB7wzBwRDvWnj41Lkk
	 5l5tk1SZjQUHtIi5pGlgdR/utUvhuBNsu9zSJrKXTJoYfGhQYzK4bId0/IuLqvLtzm
	 zdF/Qd38KvA2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D98844068E;
	Mon,  7 Dec 2026 09:51:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 454C2B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 29AC9606AE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bJ_qdPv1hr_l for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:51:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A828B606A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=YD+Oun6z; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=K3fb9exA
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A828B606A6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:08 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76jsPg2839526
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 09:51:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xqXsmNqt7jXgytcTufvosR9B1jg0w0+Wk73daV5B0ds=; b=YD+Oun6z8oT7xUXn
 dWTGXKWA9MKmo3oYoKZFVx+U3UDytzgU2y2l5rzJw3AROgITobCVtOFNaEO2dEYn
 56BeAju/Y6LYSRe4OzIsxz+Asauh2MoOS7TINrclwkI6CRlWPDXaFGHf3c6+MLw8
 Jdpxs10EdtLaR63vd/7LQcn9LG6teuFMxkvmlE9kyj6U+tF4XjonZ2jKTDaAFwYB
 tPYgW3vSZNhDHqb/2oS/WdnJ/oO24nBmibRGNDsuZDAo7xCMgVpAHRbz+5MzAHZ5
 Ixht8dFG1sqSDYZ/9J5Ge6X/FGLLqwebSKVmpW7AL5lSb4iz0P63rjK1e2IU1vqh
 CP50lQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56rtm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:51:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-383ec96a7deso5370252eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 01:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796637068; x=1797241868;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xqXsmNqt7jXgytcTufvosR9B1jg0w0+Wk73daV5B0ds=;
 b=K3fb9exA6ps9vMjkrizYc3nCPPqghM76hZ6xIEMxCpXQUkAgx3l2WnJg8ISJqENOB6
 xMD4jelacmZA0G782niP0HaAe3Ien0SQJ/+yUMXAJMTbLRB+tE1CNtTjPlnVM5psMtvv
 6+B2WR6Za+T7sYBaqsmjZCYm7jir54OthFBPbah/oJWQ1K2Y0DDoJH1fesYUXMbxe347
 OnF1IV59EWgA2LbEcSfweb54b9GafDd7ZbSuaqXirzSNDHBI2y53IVJzAzl2CxOC7JE1
 m5c/FywuK0R4lXCDLICcuct5KqZ1WOn/HOhxDk4Bf+rGpjmhD8vqPkgvH3v0UKVKS2On
 AIWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796637068; x=1797241868;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xqXsmNqt7jXgytcTufvosR9B1jg0w0+Wk73daV5B0ds=;
 b=o089+cSheCUsqkj7o5GxtSj/RlKrg9D5wN7sPNamn3xssFXnc/cwvVwYHvZ5TV4LMq
 +Nyhl7YlVmTQmFMdPAkKj8sN0AJb8b4o72COVoXMADaySdp9ql2l/DK54Vrkt5MnmlM3
 arqOt0CB10B3t/TxXVLHaspejbVYhVX/L2d0o7IpjK23Pfo6Re4ikK1J16v6Y0pTVyOm
 MctVbmTN3fPj113wCJGE7zSAjNnDUtXwbow9jlQnm8lIjc0lav1tM8kMpUwAzHQRwGV5
 jNfgj6j78CGbhSwOr2OSIiZX3s6rDJEEoFpgTTdFJ+K+JZs/cVKKRNfKG7qbRI6HcJgj
 swiA==
X-Forwarded-Encrypted: i=1;
 AL+hErF0wUa1xEAgaNaIHyC+JQyjJH9yE7bp5AzrC/WziT/Yd3MJavLDxDGT8eosYZWEGV1+HEvu6Rk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+jWkvMiG4ACQF9WXSvawY/m+TuI14BYYGdwlV5Kj4ir9pAxCMM
 ZkDpgs1Ne/y04egMoi9P35wxll/bB4H5BDeQdNNkbWQ+gyHVJLTbamnU0eiUbsoIN4MrX0VXbXy
 YBxRY2vgDckPTlSjOFDKyqm16vfGZJod0++fUm6oJqVAyrR5vM2gvn7Kt+SINFpV8B8v8A6Q=
X-Gm-Gg: AZFdTZdSGUKdh5t4hAbw90CrZrsA/UbNa3JVoCYuuFp+ItMRhyfdWgPH0EQz3QNj2Vz
 BWYR0xWyo/e8sxpOG2skNqAFUupC0soYlPpqwxN4lt7NZjHN6+ijawJKbaodukzCLWbZp08VoPJ
 orKJlPpa+PzKE+bbyWGHp2OXvJUjBISYpgX3Zp8es3Tmk+ZkfIFZ4QYXAFIEGf1jVMSfuUISPxk
 fw5gn+NO9sXNp82u63us65SaLnip8h8bsXXCjgwQCq/u4YyyuwRMOFOA3pGPUGhfIqmiUTpiYQA
 9fGEk2NOGVmslHuxcZg5qfWmWzSRxnV4xtzJ7viwqf5zyqItj/RGTgTfOtPbVg1FoFSPui6PKJd
 EJt7aq5ohVLzQNivqlWhxvVC1m9vPeULs/S0uav9yGEe9AgjADRsmnhMhi1TtQev1QU0l/BJSJL
 08tGoX
X-Received: by 2002:a05:701b:4587:b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b5d7117d0fmr7812801c88.17.1796637067282; 
 Mon, 07 Dec 2026 01:51:07 -0800 (PST)
X-Received: by 2002:a05:701b:4587:b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b5d7117d0fmr7812792c88.17.1796637066761; 
 Mon, 07 Dec 2026 01:51:06 -0800 (PST)
Received: from [10.152.202.155] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6487115sm32451956c88.15.2026.12.07.01.51.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 01:51:06 -0800 (PST)
Message-ID: <dbef633f-a91c-4090-ae59-ed7558a96db1@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:20:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/9] qcom: smem: ignore partition entries with
 unsupported host IDs
To: Sumit Garg <sumit.garg@kernel.org>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, trini@konsulko.com, 
 lukma@nabladev.com, marek.vasut+usb@mailbox.org,
 balaji.selvanathan@oss.qualcomm.com, Michael.Srba@seznam.cz,
 quentin.schulz@cherry.de, william.bright@imd-tec.com,
 nikroks@mainlining.org, macpaul.lin@mediatek.com,
 dlechner@baylibre.com, xerikasxx@gmail.com, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
References: <20261124164700.1606518-1-aswin.murugan@oss.qualcomm.com>
 <20261124164700.1606518-6-aswin.murugan@oss.qualcomm.com>
 <179570251039.130558.7019012907538146753.b4-reply@b4>
Content-Language: en-US
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <179570251039.130558.7019012907538146753.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXz/VKGslYK3YT
 f3vugOa32anijEatHCXwdCaSNRzeUfpbFfWz+fmXZWax0sKis73v88cJUdMYCQNcL6UVvXsXi4q
 f2HkShl0lMq+5a22cNjTTmx7KpXIDoc=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16818c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=GTllLYnYKGKIdJnLBbQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 1dnCTZI_lUNiWI0ZkuHymg-iqFiJdwAb
X-Proofpoint-ORIG-GUID: 1dnCTZI_lUNiWI0ZkuHymg-iqFiJdwAb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX9u0fJiVP5Pb5
 Jbr/rdzbDMdocV2q4u5xpNfao3/xK2e2yy3gltX/9DGnMBzBzztWWqMEOU+BuzE4WnKRAPowTyC
 0wPY8j8DO6B1q2vzkPXESiZHUF3tOwDIForfOo888bvV8jLnNuu4cshA6nW+qz1YPHzyLBCMAuO
 6moih9SxRc5iKyQOO9++2rT+CFhISYViI9GZAcm5grQ9v1nyF11XrRkgsU3dONpxFGeMJcEz7yf
 /KhD/VIBq22X6Pj+CfgbwsodTYxX1s3Yv5u9svSC/QDuNswCtyw4y7nE282l2M0kxLRmXFPcNxB
 eP2bd5LHcJakJ4cblfSKRZU0pX9DU50wTXvMhTSu5J5gH2JY1foGemRDI2PDQW2gzeNNSq6dLRf
 gqUkOtjl41ygX2N06sxJRQkZTmMJg5uAysv0ZEi70uwamO+2J/BjzVAhUHWgnI0OU6f/iqQW1IB
 S8E/OJIqVR81TLPG/yg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sumit,

On 11/26/2026 7:45 PM, Sumit Garg wrote:
> On 2026-11-24 22:16 +0530, Aswin Murugan wrote:
>> Shikra and other newer Qualcomm SoCs report remote processor/host
>> IDs in SMEM's partition table that exceed SMEM_HOST_COUNT. The
>> current code treats such entries as an error and aborts partition
>> enumeration, preventing SMEM initialization from completing.
>>
>> U-Boot does not use these remote partitions, as all current SMEM
>> consumers access items through QCOM_SMEM_HOST_ANY, which resolves to
>> the global partition. Supporting the larger host IDs by increasing
>> SMEM_HOST_COUNT would unnecessarily increase the size of the
>> statically allocated partitions[] array.
>>
>> Skip partition entries with unsupported host IDs and continue
>> enumeration of the remaining entries.
>>
>> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>> ---
>>   drivers/soc/qcom/smem.c | 5 +++--
>>   1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
>> index e20523e2cec..7a5a43e1274 100644
>> --- a/drivers/soc/qcom/smem.c
>> +++ b/drivers/soc/qcom/smem.c
>> @@ -936,9 +936,10 @@ qcom_smem_enumerate_partitions(struct qcom_smem *smem, u16 local_host)
>>   		else
>>   			continue;
>>   
>> +		/* Skip hosts we don't track; other entries may still be valid */
>>   		if (remote_host >= SMEM_HOST_COUNT) {
>> -			log_err("bad host %u\n", remote_host);
>> -			return -EINVAL;
>> +			log_debug("skipping out-of-range host %u\n", remote_host);
>> +			continue;
> I don't see this to be the appropriate thing to do since you never know
> when a use-case comes alive and it keeps silently failing here.
>
> Kernel SMEM driver switched to using xarray for efficiency, can't we
> handle it in a similar manner?
>
> -Sumit

Thanks for the suggestion. I agree that dynamically handling larger host 
IDs would be a better solution. However, the kernel implementation 
relies on xarray, which is not available in U-Boot today, and porting a 
similar mechanism would add code and memory overhead for a use case that 
U-Boot currently does not support.
At present, all U-Boot SMEM consumers access items via 
QCOM_SMEM_HOST_ANY, which resolves to the global partition. The 
out-of-range host partitions are not used, but their presence prevents 
SMEM initialization from completing on newer SoCs.
Given that, I think skipping unsupported host IDs is a reasonable and 
minimal fix for the current issue. If a future U-Boot use case requires 
access to these remote partitions, we can evaluate and adopt a more 
appropriate dynamic data structure at that point.

Thanks,
Aswin

>>   		}
>>   
>>   		if (smem->partitions[remote_host].virt_base) {
>> -- 
>> 2.34.1
>>
>>
