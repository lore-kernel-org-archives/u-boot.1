Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D9A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=niBEh0bW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGF0u9mB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNpxiEDv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F23340576;
	Mon,  7 Dec 2026 12:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzGAtxM0x5hp; Mon,  7 Dec 2026 12:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B5F0406A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796645000;
	b=VDEKUElPFXFD1xvBvEs7IrJPArKX63UmvnbAJyJSIOZqrhwOfJ2wG6mnpLKS+hy+1FPA
	 iqcygcXc0LYqlUROfoWbvLjS3RZf4Bfgf79HG8WSZy2eDSIVSU8/m4lXLviYmlujUvqHb
	 3EGTt3WiUDISA25tbZKSQJ83jXxKiBIE5e17ecsH/UERj48hjq+47/lAjE5GoyHB2+3mx
	 rKTg5kBVSi/xn5Lv00bb8pfhDpu0Fr6V32RpDO0pRMi551ztzmkxVQfVdhrHdbqFzTFR7
	 H3UqFdCJuwsFT8KFuFPpys57s/n/Z1fp+Uy6L9FndVLs9h+swnbbihED+gExEqy7eqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796645000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6HJlZOyIZNyv1g3Z2SZvu0mxYEElj+VgHI9lgkmfrkA=;
	b=WnOG14FObisL6w1jRjhs/xMy28ffaFevDY24V4jp42x7Ns8DjcsysBCNxrm9vcTZ++8x
	 xzp7Lsw51xr929OhuhBzJHgjAhe1jy61nQzIJUGD06sUZ/1EFKP8njh/xn//r5Xbg7sh/
	 FXte+G72YDP93V3MtRKTAeHSTJot+6/uVD5orsd9TkO2bw72E89gb1O+fFFtTPxJT8Ult
	 LToOGs5PlxDNJiNMdTA1cL+kOO5xwoueaLb8rXT0An/GpjultefjyB3kn9Xo4SWyQIZHT
	 j2hwhA0KbhCKMzG8fsaIRYV/lEQOkpCLSwX193DZ4XGlpyK+x6IdKwNNqeZFptibFTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796645000;
	bh=6HJlZOyIZNyv1g3Z2SZvu0mxYEElj+VgHI9lgkmfrkA=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=niBEh0bWURf9bCDf9OzCr2L2ZskrmWzPhmdaSrXCbIc10bpYk1Lc8vXM3tA9RX2IZ
	 qpxPdEpZMv/02D06tIqZNE4eYsADhJZ22JBXN5upee3E+YhBCHvclMLhApaVByBEKh
	 1+5kv8JPNA2MCOXRLFsMzrnIutLWc91ivb6UYXV5BJaZXJEHd7XHJi8eMtL10KHm2G
	 G//eqvrZCu9+qQJzNxYvfzp7DSHcop1zRYBrq5RiU7qaD7hedKi+iG/YSDHqTUGWyu
	 CshE6i5Aoed9vvHUnSMDWCZhPDWD9dj0e/B2twXZy4UA9JE+uHlAMUYyd93Iy/VBtW
	 hwIbLkImfNMHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B5F0406A5;
	Mon,  7 Dec 2026 12:03:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DEFBF36A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C4E4C80E5A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SVBWsWHtzetT for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A12F8111D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGF0u9mB; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=PNpxiEDv
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A12F8111D
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:17 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APp5Z069096
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:03:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=6HJlZOyIZNy
 v1g3Z2SZvu0mxYEElj+VgHI9lgkmfrkA=; b=WGF0u9mB+ENe5Dyug32fE2aJObf
 P0fWZr7bxUMPQmx09pr14p61Yw4yg/1L3QWJPRK3geJmzZsaNn9R3WZ/Xd9jU5CB
 Xdz98+842uOet1J8+PQEo+MopJrWvQzeYktDI7TQ6kERL0hGjUDSq+P4A+XT79IW
 g8XDD3p4yIKveRKsQ42X9n6QBnPhR6ENsPIcaT0ylw+a5bNQkWwZ8SUW+g+satJG
 xuFzqoOAA4ghCDSjQap03UT8XTzEMPC8QMpY3w8YFR/aBLbdf260VcRRKXvzh9Kp
 1VIy1Jj691b7EsGSkXL9GhDrlOj5or1Ebz3A/wcUhIAK0ytOEhz6sjqku9Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gnu5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:03:17 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso4836035eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796644997; x=1797249797;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6HJlZOyIZNyv1g3Z2SZvu0mxYEElj+VgHI9lgkmfrkA=;
 b=PNpxiEDvuML2+PmagO7Ml7FY4T3gBXZ4tHV6ud3XqpvROUxflmjVJHFGDyCT55TeA1
 /pF80miIVEKI5bH9BsKtXFuyZ9ESjBWtJKCGqwfW6GJx3KoAHXzgJoBj3k5h4uh29joa
 F9mNrYgXvSxXp0ZK7CAF21z7HeS4c5tdre7V2yXsj9j7Lk7wKA1rhwCYPqJDjaugCJHG
 Huk3L5n/Fsl1AVEj1czPhHrWZ8Q4t4+E9sR+IbW4ZSY1lhu5OcJ8pxWVt5Vge68IT4JL
 ljLPBW92EezxaOPaU9ZdNVLxoyUpDvlHBiq6+5jAZskP2kK1jy0j+APapaJb1cgRNxeQ
 0uxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796644997; x=1797249797;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6HJlZOyIZNyv1g3Z2SZvu0mxYEElj+VgHI9lgkmfrkA=;
 b=x9/YpLh8HJ6pGWHOLti75Nh0w3zxDDJyFR6SA4O22gIM6S/g3nJCyEXh2CRL6CCebJ
 IbpNTRiyP7EHjEdyIhSwUl2JDlGz4IQMbhmkMfUxFYugfJHXZv2w8oIz3iMGKmzCoq4Z
 56OH1nGYtfKODANnO8BemOXiq3fah6j6Ymw3xVM7ccCXdVkgp29bV4ijKL8zrnZxC1UA
 i0Ib+HpmPAc+W2t4/uTwYYCftAaMxEuZQ+NZkcIjuExgVO0NkJG4gSF8rJEp/I61DGdu
 gaDG+Mc4UaYO+/nRVWsr9BnC4Ifj3mEAXip2UaEgrzcPQBBILVsuvvn99+BwU24+83tQ
 aB6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEj+BjeJi82STbeIIrIBFuYotmF0u8IgaxUOdu+Bvt8ug2zyVCtnSPO7nlbwQX+03FhvvGGpzM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFEcNA7ctOL6GoUEWUo2h/CE4FB6yix1FZLwLPKlABcHk7B+nKl
 B7lTE+S1VUFWs7eVwBFmBNJcMg4XoXsM4rNO6zuCBqDm6LOs+FZNwr/sqS5aB9MKBR6yzEV5pdo
 +00TWa/d9bcZRVYHRT6ZO4TX6l/xtpSonBhd99oxFvTfmDKCOCgN0FkiZEVk9dSK2e1+KmjM=
X-Gm-Gg: AZFdTZd4KsjiwexnWoLR1ki7aJtuH6h4lG7Dw96b8FqpmGYeYVtxHYGqye9va0I7D02
 xGciVg1vSYyy7y312bROiEgJAImKLcGQOLVJQBnYz6AO8La497sLLmadshxNRI6bJmodTqd9sCG
 z466XhL7gfQoU+waPrXFjdDKB1ylI88VNzavBqibvIvaeAX4HbodExvh2siXwSWJK2JX/uaHik9
 oHWrKujIQZJE6qbBc9Hhue8yj+S3fd0NAo5elmexIqM+lkkm1APL4HRGK/HWSwNaBarbqMbBj+u
 wvkp1of/tnBWn0eTMN6VibeQyWugsjxtui1YM3nQxdfbmH2g9Th4PPrPlDmpCFm1JSweX8hZ5N4
 dSNrdPLoEejVzRd5Ig/onST4ezAhbOJh9UVU7Jqlm3utA4swGCnQk9MSxipMaczrj7cBvrXKmE6
 800/GdcbetTjCeXZFmED1+3YEm7NOSubP8LHhZyAn4csJs9rwuWn88ZhaoBfLh8H0eehA=
X-Received: by 2002:a05:693c:42c8:b0:387:4409:ae3 with SMTP id
 5a478bee46e88-3875222c9c2mr10178274eec.39.1796644996713; 
 Mon, 07 Dec 2026 04:03:16 -0800 (PST)
X-Received: by 2002:a05:693c:42c8:b0:387:4409:ae3 with SMTP id
 5a478bee46e88-3875222c9c2mr10178240eec.39.1796644996264; 
 Mon, 07 Dec 2026 04:03:16 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.03.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:03:15 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 8/9] configs: qcom: add debug UART config fragment for
 shikra-evk
Date: Mon,  7 Dec 2026 17:32:25 +0530
Message-Id: <20261207120226.3658324-9-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX1m9aH9i+idT4
 OJ/N/DJieHRKLc0wjR1wFbEo9s7n9TmodeMSGB6teXobspRRTSct6+ILcjfvB1wZcJl8QD1PiIb
 vMV1xBWqo5xVR6FzdMVJ0nV5MQhkgQs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX0ZLMnf51Xj0w
 Hhc3/wDdj3ywBV/G7Dn/SxVB/lF6yc/IZzhlPXpFTpnIOJKGlt+9803p9YIpxGYDJRNfVWf0gEv
 JUgONx+NB5mX4ZhlIxvkMGfRx7lBmbkXOa/e9fC3iSEgh909319TQ2A5xrKC37z18lNQiSo46wj
 mgByguADGQgR46Mvxy9uFSxlUs6Q6a0+C52JaGgu1dIsLAkc1crCqAbyGuKxpj406IXc+vS48kg
 2XK0WnV+8H6i0C4WJTtpWdHOytw7cBr43sXLh3r8TFCEHXjg0ukDOol00VGZG8oHQyPackMTouy
 n25t0EuxI8wMlqSEPt5LdgWapjX7dmxPOoKT4YTmdAiGHP1zM57zRTFwu1KD9cinExu4mlPBq1j
 eNyHKOkOdhMUMv5gvytyVjqYsIyULmdfcASL8GLsmjci09YLcr4L8EkMyAve35fxZxZ8BqT38Zk
 q1sQh5tk3xWczcDO2EQ==
X-Proofpoint-GUID: r3d9VmqfahXNSMoHb0YVfRgDqiKOMHwr
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a085 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=3Z-LdhOq5Ikn1NNAXfgA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: r3d9VmqfahXNSMoHb0YVfRgDqiKOMHwr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037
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

Enable early debug UART support for Shikra

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 board/qualcomm/debug-shikra-evk.config | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 board/qualcomm/debug-shikra-evk.config

diff --git a/board/qualcomm/debug-shikra-evk.config b/board/qualcomm/debug-shikra-evk.config
new file mode 100644
index 00000000000..034ab3249cd
--- /dev/null
+++ b/board/qualcomm/debug-shikra-evk.config
@@ -0,0 +1,5 @@
+CONFIG_DEBUG_UART=y
+CONFIG_DEBUG_UART_ANNOUNCE=y
+CONFIG_DEBUG_UART_BASE=0x4a80000
+CONFIG_DEBUG_UART_CLOCK=14745600
+CONFIG_DEBUG_UART_MSM_GENI=y
-- 
2.34.1

