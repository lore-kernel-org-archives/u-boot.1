Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B751606A339
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XqK2QXPO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=An2SB/7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SWPRa17+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 248694060F;
	Mon, 30 Nov 2026 17:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TUdzGBcf8ard; Mon, 30 Nov 2026 17:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7850640649
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058356;
	b=Z5S99syjL2TT5f8W6IjzZ2kP+TTluLIy2PcmQCNHZ/Fh8LqWm2/bXoAo1qRv141pFNqx
	 EGLRdF0UXALMUFA3D+/VpANTPKlTGhYAxDl8CTRl+v09P9T/+u8GXOb4UKG+zMusdedJH
	 lCRimR18y+D6H72S4T1cwrJY67oxTEAN8GezKpDS/+EA02//I/RshNMNTOWgNj/7yIRPX
	 QtxHsX65o/KpOsUdXkjxde/wZn75UP/slyuXitZV1hfwz74/LmA6NmT7JUwqVIZto8Pkf
	 9y0dTychSnSCbQtnpFJT41Wx+yTInduDmO7og8LC5d2yKpDmIg2QZgw5ZdJYfF+kU/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XzTU3hb16yqUdWNajk2qMMGTp2AseB+tbpi2pFziDAM=;
	b=pF5FTNqJWit2h8UhTbpeYZbcj+fie/APJn2TLuGLRKYls6Fa7DqRZrjssBX8R0F+gv+3
	 VVrYRUn7rmsAAog7fQ3XlP0oPIhNhp4Fz66i8wEosc4jm3oDIF66CbEhWAPACRag63KHY
	 8oHfEZ9a2ZqdtqvH86UWUiu/bfDKtbehHGLuioyYKiB+ub+g4J1uRTRYJ7vyPUbgML0u9
	 St9/QHoj//vwfT9e2EH5CTeqqr849M6QkXLVlM++4aksqKbDCZHrGno2qjn9g5An5qez1
	 Peg661Yk+wLxBhGA6VSjviQGowNV2hQArgfGxDb9EoErt9qt+HKVhMXtrnjsQ3A3yZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058356;
	bh=XzTU3hb16yqUdWNajk2qMMGTp2AseB+tbpi2pFziDAM=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XqK2QXPO8wqZG93SuIcuC3sGvkqD7VmkYqv9J510Kgb0QIIpKuoC9UlTuSWbiq0HX
	 mWKaTWW3z4rnQ8wdbv0XiS7DOdmeURlg0PplcQBfxVFrYFef/TIgpcZCjf2ammq10l
	 EiLUF0CLlTS4/GaXoaD46fryZEhWro0e62Gj3ylgZ518V4mHQXWFlK8u1LBhqQ+mMS
	 PiKaEytn18Tv7Kp7megZGt9bXTnAYNic77mtD+ZknWapINHTAYtOzoCR3qu2xc4cfw
	 slz76CEIVXzhEggY9g/UzQWW4pOF72Fpky0DLUsScExlpoY64gb02nZ4fcBsuu5NX1
	 HQ8o9CRoqM4Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7850640649;
	Mon, 30 Nov 2026 17:05:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E1A55D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:05:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D2F3780E2B
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:05:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7lv4O9-0TC2f for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:05:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 463A180E27
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=gopinath.sekar@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=An2SB/7z; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SWPRa17+
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 463A180E27
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:05:53 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjnVk2190710
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XzTU3hb16yqUdWNajk2qMMGTp2AseB+tbpi2pFziDAM=; b=An2SB/7zLD7oQluI
 3RDrWA/qtUNrCwY1QnoWAFmrHwdudI27X0mp+zHiGwvFIYgcmZdKTyYpxSF2S4Ur
 zCbmOAtfQXbjlNQcSszNRTrlx4QXXRoSGs4CxWwrtSy/zqTcE5SY7bBnREP+o1gg
 /6/Iy2iQJ4GbZAxh6kk87OAgshnm7Y6OKOL526J/BKZZhiVBmVT+F8BwJmOE4Fnp
 NXizeG0W/NV71cHYatLArXocInDGHagq6oW6I3bYt4FZNghCJwGKx3W0G5FO5brX
 hOI5cM0aoujep4GmH9qurAmdM2MMtkIIu995HhMkxxjEFFJNU5fhtOZeKooGEzmn
 +Wrnjw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dspbt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:05:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30c58d35c0aso1456110eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058352; x=1796663152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XzTU3hb16yqUdWNajk2qMMGTp2AseB+tbpi2pFziDAM=;
 b=SWPRa17+z1ZvNwWuZ00VVsLgeF5tklKdg2o55+Y+5B4wyttu/O7WjXYYc6j5a6XEPr
 RM3J1I1KnHnwh/ztkungwr0/Dj7ZM9EPwX/+wM4mLzIUn5rrWfMbZyBVfuUuxxhgRfpf
 Y1mNfs0ZZXIGl/VzFl4QEIDXj6lVNiJswl6orr1Pjiv9REa1A2/EnS/mf7ilYnkjBNIl
 Paz9f1V0EJ/ZvjzdO0W5wirS0LmnGEv2+yBkoTSlMWWc35acAGxXswjF2cUjIxw+ndcT
 +Upq8pydFpUBf6L5VC7BmSf4VgXJyIf0w3tQ+6TiakKmi8dknQB0bMF6olxAw2Pwf8mq
 A81A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058352; x=1796663152;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XzTU3hb16yqUdWNajk2qMMGTp2AseB+tbpi2pFziDAM=;
 b=rm19YWIvwCw/fA0AhfB9u7UcCPsswbomAyx9S7y9jOHo4ed/WOdTJTpZY3M+51WE8q
 RTloyKRsca6mgsAj2KONXrwgtNjF6NY+GT8zyPYNJ+Si8WmozjTNbJydB3ne/36zXhc+
 rs6vdnUCGyS6RgHv+9ZxImFcvSp7Z/nLebHXsdBAYYsouGIHd/xX5krOj+nrJEFJvo0L
 OpzCcjKZeBI+u1rbgmEC8XFIyEPcUcoz3uqW6qhT0GdgWmZXIh/oU5KnGTt2USHoAVkL
 e7NDSo9imNea4vRjsNdH3dFbpMEIvQz1P/f5B5EfR+805LF6zWvsLuEJRiWXTIomcC5U
 rMeg==
X-Gm-Message-State: APuU4Z/mUivywlIJ2nlD5os85ylFRP3K+KypFdJGZRa74yjnrP8FM8K/
 B0DFNFdsTau/swlOLucNqegrzHWfPV5uTgLDOY9EgnPictjFFew88U2ImKLk23xIh60LlLkDi8t
 JQ+Cm75RtascuKOKX1YeastyLJF2h8yc57SaJftjki6QmwrSh02p7B5QKMA0szo1mvAinvbsZjA
 6QXkE=
X-Gm-Gg: AZFdTZesyH8OqGI6jjWekwU1KxqLgfZny3sDelYms6Bp72uhQakCwmZp3vZ/YpSv25w
 I7VwFhtFBcRt1HxjokVRELXxrkRnB7uYcuiDPnKEenUHzIIb7IMPYfjMN/vvepWe64wvnFdQksH
 WUEIve4a8SIuHBIcij6xzzqj5h/wvD+n5jpRiIIgaRG21fM7PVdf9P4qzyKbe9RBz5eId32wL+P
 5YSaDqpRxzGW3c1THNavs10rNZb7iAdu5fxFZAqWAQU3WPAK595chfNwRpzRSpZGcHvx/OH5DqN
 Mezf0m5f1RTgS+sIOYUZk4XJZj2cN1F5kDt1lkWT3WEZlBiwMtWfVdQ23RFc+sfX2lfd1Ox/vci
 52ddwLb3dH3+hUnL0luYBeGGqupksbI99ugZ+TXLIkvSdqZ5fORT3+3KLIBLwj2lG3nLZV+5hO7
 4RVVMz/w==
X-Received: by 2002:a05:701a:cc90:20b0:146:ffa9:2117 with SMTP id
 a92af1059eb24-1b5697a0445mr42108485c88.1.1796058350471; 
 Mon, 30 Nov 2026 09:05:50 -0800 (PST)
X-Received: by 2002:a05:701a:cc90:20b0:146:ffa9:2117 with SMTP id
 a92af1059eb24-1b5697a0445mr42108435c88.1.1796058349707; 
 Mon, 30 Nov 2026 09:05:49 -0800 (PST)
Received: from [192.168.1.3] ([106.219.178.136])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5567ff27bsm92893717c88.6.2026.11.30.09.05.47
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:05:48 -0800 (PST)
Message-ID: <e9dc1081-4696-4496-87b4-5a3c14605c64@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:35:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] configs: qcom_qcs615: use talos-evk as default device tree
To: u-boot@lists.u-boot-project.org
References: <20261020-qcom615-talos-evk-dtb-v1-1-ae2d2b48b0c7@oss.qualcomm.com>
Content-Language: en-US
From: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
In-Reply-To: <20261020-qcom615-talos-evk-dtb-v1-1-ae2d2b48b0c7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CBaqMgFvtCvIOveOY9FuqXd0dsF1PEFd
X-Proofpoint-GUID: CBaqMgFvtCvIOveOY9FuqXd0dsF1PEFd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX9C6V/qIkCOYD
 fb5xp6MqzC6rKQgQmEDMMAL4s+o5GOjwKae1swEZLwZ4cmlRaUV//DUXCnmFA0gYoqtL6GmBjAg
 EDsjbBMlhtuWIXRle5fHb5J175NOuF2eUyy1NIVqa4AAPhTQkr2eSzv++FrojcUf2SWQfnwvjsC
 GeO1uTk0LNv+cevG8gaNtZrPaFCMbxrAI5uBmiaZoIef0AVxWToUrqVbPLUvkslKiZwXLGH1YOT
 8JQH+Vh+2g4fVg0e1K3KASjOLowY+vdtbVtMBZ0rdgW3xkbsSKh4QOvkZnjFtDdLItVKP4amPbF
 wDw4qQol3yQHEB7sF3kSwogDnWmpCUikiSVU/iC6ST5DNjk9Hf9w5QXJ9HrDjs35P7V3qF0A8c5
 8AzpovJxZQ8Opn5Qxgoz7d//2DNNvM1wSIn4s2vOkq3yED1HHDPTw9ZL2OT+4rxtBO4zB1e5mI+
 iOnRugrdW4ckLwo6R9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX1HdQsLca48sQ
 wOoFA8bjJEWwLwEIHTjMZs2eJF7InL6uXOBdcbfsEBsfxJ/a8z4ezQH2tOuMODDoxf5DIoyfGHN
 VNrUlkIL5/WOTsecCPLmJebOKZYS+vM=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dacf0 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=jCNHygwvtdUFbBAtyvamYQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=JAxMmntD74ASN7kMYRYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300068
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

Can you also consider renaming qcom_dcs615_defconfig to qcom_talos_defconfig

On 10/20/2026 3:52 PM, Balaji Selvanathan wrote:
> From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> Switch CONFIG_DEFAULT_DEVICE_TREE from qcs615-ride to talos-evk so the
> defconfig builds for the Talos EVK board.
>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
>   configs/qcom_qcs615_defconfig | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/configs/qcom_qcs615_defconfig b/configs/qcom_qcs615_defconfig
> index ccc3bf24ab1..4e3e97e6efa 100644
> --- a/configs/qcom_qcs615_defconfig
> +++ b/configs/qcom_qcs615_defconfig
> @@ -14,7 +14,7 @@ CONFIG_DEBUG_UART_BASE=0x880000
>   CONFIG_DEBUG_UART_MSM_GENI=y
>   CONFIG_DEBUG_UART_CLOCK=7372800
>   
> -CONFIG_DEFAULT_DEVICE_TREE="qcom/qcs615-ride"
> +CONFIG_DEFAULT_DEVICE_TREE="qcom/talos-evk"
>   
>   CONFIG_QCOM_GENERATE_MBN=y
>   
>
> ---
> base-commit: e36b675ebc4c41f1f4187c46d363d581c371d538
> change-id: 20261020-qcom615-talos-evk-dtb-ce2eb9b54bcf
>
> Best regards,

Thanks,

Gopinath

