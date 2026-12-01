Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85C0606A327
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yV7fpBUp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkQ4qkvI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/8ii55N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 712964051A;
	Tue,  1 Dec 2026 13:15:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fv79QwASMXqg; Tue,  1 Dec 2026 13:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2171C4047E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130913;
	b=dL0jOTmQAiYVf1GTiYCC8HLyUp2NV75MbZjaThLFYAoHUB3WcwgabHKPMY28BtvptyGi
	 VMUP14akwphZdKq3vaQrrb8GHw5BDg09tyv41aLuSlXJvYQTw/AK4bVlsbRtih93Nr132
	 2WMCL4pgJIGycCp6h63HA1h4AZAQM+dBdwEFf+DYsCHU9l8gTEv5B7T9X5QukYrlzuWkC
	 rayKaZVCf3b+xgJ1N5iK4qasu+JYsvRFrg7nGDQFtd/QEISk4a9lrWo18RScSxchSppIW
	 zdGrndOdxjsioTZwhjn7M3gQYl/DuK3kR7go083jsc+DNPCxBioV4rtFOmyZ/vlFr5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date:Message-ID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1QDhBxAgpXhx1L/udqZKCuOygjYUZPMlHHcTi8up0JI=;
	b=omBT9lnzv0m6Pjw8Bp4hgocqIL+KAJtwCKbM4uHy4dghg4dz6qZv9YJGBBKHz50704AL
	 gv9psoHHiPkFdJzy3CeIqgbDeSfvcg5r+oeg0HXJlpzPBdoEMojaqgJ/vWcOa1ZgwGqkT
	 Au1bfMTrOcA6lA83VBTdESmviMUisjfyc/+Je3AUjzqAFhTgvA1AxaaEnSDicIohWMQnQ
	 rXm5Osv/T1RIzzEQrv05V9jIzh3Laiq3DfPi6aJoHOFWyK9eiap220xXyEWJQXkb77uxX
	 61ga3zg95oRAIUfnxYtaMmu4x8pF6uIh0xT9AS+OHcevK3JXwEztZIt88baemCIG8Cw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796130913;
	bh=1QDhBxAgpXhx1L/udqZKCuOygjYUZPMlHHcTi8up0JI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yV7fpBUpsE2lYFLYe9LE3n84sF5J3la1PaQbsbnQHhB/Dtl8MP8zhHhVKrMqBxD3S
	 KyZzJ6YM7R7lwaPYsnsejRhyYEzf0l/M7IAQnHwBqeKM9fpDZs9MSl2eOcJeTeZ5oC
	 D8IsWyAK3h4/rEHFaWUuxWG5WJTUMz2q0Q8k+lKMUgUEbLQWW9IWkIV4z3ysRXVxtm
	 XpKmRUtHNhopDzwHKzMy5ZVKjdA1GdpWcppgkTuw0FkQY/8sWke4XWIc2cUZZ7alpT
	 ChrsnE5tU/+kBlfYK/myUW/7Abm/RkHtvxI+vEDf/rh0MzTPfIvzo002Qczpb0BmMG
	 vEcir3m8ORnSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2171C4047E;
	Tue,  1 Dec 2026 13:15:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D057D1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F34B60777
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ePbqzqlylWMx for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 03:58:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABFDD60771
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkQ4qkvI; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=H/8ii55N
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ABFDD60771
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 03:58:11 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B12L5VU1239074
 for <u-boot@lists.u-boot-project.org>; Tue, 1 Dec 2026 03:58:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1QDhBxAgpXhx1L/udqZKCuOygjYUZPMlHHcTi8up0JI=; b=lkQ4qkvIg/TVCc8X
 5VN1An8Js9VD0EnNLxaKvrzCGffIo0ACcnJ92K43rTPL46/BDi2/HBKdOjDavuw8
 olm4MS0WFiQMtXxFPTWS5uFINQS2s6oO/eJJrnTJ7gtXBbvc5CMkK5E6aZ4w9ZNq
 qLA5hBH/LzJ+bJou163PCA5SrLVPkF+2FxeCesV6q4PFWLg2k2pCLCy43WRHm/Ob
 +64HWCgQzoKaOHQLl+jQzucN86yUsaxATqdHxilx23J5xB55A9xyu/k69x2o+UpX
 YS79zANZGanbCN7uFCjVcteoxfQRtWgH54B9C4GZcWbmb7OiU6taMh0Z+KIFb0gw
 cRnt3A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb609rh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 03:58:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3869db50548so883603eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796097490; x=1796702290;
 darn=lists.u-boot-project.org; 
 h=message-id:date:mime-version:content-transfer-encoding:content-type
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1QDhBxAgpXhx1L/udqZKCuOygjYUZPMlHHcTi8up0JI=;
 b=H/8ii55NLy4klO89wFZdUGyNa8zruCpVpLpUBonY8QVBA+OR4v+8VI6hFHtkJhMH+6
 r9T1RqN+Cb1k85p0uXv6dQFgocuNHoh8hWyXYx2HU1JZRjmShaPBVJ5meb3WBSSefPXV
 1lO0+hQUAo69QlRDYUXXnzpw/lCWUl1EVZoekOcQiJFB9GskDn6W9ol8C6lLhhLVOfSK
 02wytJxJ1gRmei4Gdo/lOhzgCJ28S9rNj2A1HdY9zsWvydNjzPcyGQwJqAoJFlj7HEFu
 M6dLicLT27XoLUQaIioYx1pljH3HbwJTfdNDpwfTg4YhgccrXIaQVrWy88f3bYoo6wP2
 2Dpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097490; x=1796702290;
 h=message-id:date:mime-version:content-transfer-encoding:content-type
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1QDhBxAgpXhx1L/udqZKCuOygjYUZPMlHHcTi8up0JI=;
 b=fOlvMpcDJPT4dKoZlarvFFpVTC9psVS6JimJH8d47cylQwYpw3U8fdRJ1cp+72qiGZ
 D5srIhdPTZy9RUmcOT2Hy7GHtlTAwxZr/WiLwIkUl1KdSsDgkVUSU2S0yw+o1krQeiJB
 bqKmTq+M0YVo3X9SkRAMkrhe6k5H3FLD1b6nIFO6WAlmO++5+9kgNW2vkrJubrlMACFW
 gjriLh/BqO9CV3VW0/u4OCWax3wn7E8pt23vVo1znDKNbMFqJUXpHic2VQjJ763Az75j
 JGawN2K+BHwxSXXGn6w59c7bA3+Ax9nZ9NCjRA/Hs/equbFUqrQ7MXRZLosbZFna9uAK
 fbJw==
X-Gm-Message-State: APuU4Z9TQeetrut62ZNfD6SJPlLAtFApwiSX6Qgt6EvegY8+NfgtooJj
 I9LTerYcYxwOOkjeRJtcui3HgmEm3Oh6kdAfzhrHNvpqDvDcz8RHH8Dy14K8OTG5J+54Nas/B9I
 8kVCNC6dy0HeXktdMzBQB+BaMUKG5auojVj5O4u0igwRuMkkMy2bH0cXUe+gfSwC5mAyWJc0=
X-Gm-Gg: AZFdTZfhZi9fVXZhRR4pVaX7aR3WamiyJAyUK307MiUYS8ZMTAIbhoYrZlmROfEd8Mn
 NX1xJg9Kz2bzMvcWSMOisjL0UdmN6N0VYidxQWlUDQXgvI2fML+wBwkEehoOCrd2yuNL2w0TINd
 YazaaaAn5t/jCehtWC1uccwePmKBu9FE2tCCAL4rJ8B1vETDgJPk5TXkarb7uc6eOws5wgGNEVO
 dEbYRhUjJ4B5RDcJVZL4sE+/PYZbDlea21bRh0Ju6jgCoONBXhFjkyux4hYB/WmleVkt1BNUMHY
 +q768QhEja7nVE65uA/0OqlDsRQSwEr7Jo9JtA0+13fhNj4/6B3/vBcOi9oi8lodQwO+QIai9VP
 Za08VyXNQpNkcOyHPixYQjMxO1+gIEL0S9x7TQ9yHrZCMn5KyY13OcnZ7WdeZW4+3iJCDJvmgZ/
 w4SxfBBsbqR78i
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id
 a92af1059eb24-1b5568a8a08mr47984283c88.1.1796097490169; 
 Mon, 30 Nov 2026 19:58:10 -0800 (PST)
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id
 a92af1059eb24-1b5568a8a08mr47984257c88.1.1796097489676; 
 Mon, 30 Nov 2026 19:58:09 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.235.151])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm133295517c88.9.2026.11.30.19.58.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 19:58:09 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz?= Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>
Subject: Re: [PATCH 4/4] ufs: qcom: implement MCQ resource configuration for
 UFSHCI 4.0
In-Reply-To: <dd22c148-14dd-4bd0-819c-cf08fcb272fa@linaro.org>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
 <20261129-ufs-mcq-v1-4-1a9552f4993e@oss.qualcomm.com>
 <dd22c148-14dd-4bd0-819c-cf08fcb272fa@linaro.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 03:57:49 +0000
Message-ID: <179609746996.2962945.5933359725356656119@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxNSBTYWx0ZWRfXwAyGCXFkAfPr
 RClmS9547n+9nxnIUdXtqcC+cJbiVT5z7UN7/qpGUySTFdgBVaFLxMWV/g3Zc9oi08DZqmoVYZR
 Fr1no5HLRZtkHOKrHSZwQeKM09NGykk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxNSBTYWx0ZWRfX4rvBY14C77sR
 y+D1gq0hrcEmarmMIjMC1HT1EUOiigCeLOUe3z4a6JO/T70J+MQdGjy2xIfyISSQ5AzfoatfbmW
 GaTE5gnJtdjpN+0CHn4/qtVucNGsCJs+2hNVwbYxPLXtTUgIcoYrVERxgv8t2pf4RMg58+wd7Uw
 0pDy68r3+5bkNuT2LPOgWMjhi4hXeyoBq8LUJNYEdwlxZM2VuCc3E0r04bFEvi8PEboAWZlvdby
 T3o77IOaCl4uzW3bzewcm05/Sq2rF2WrW/rtCTC4IhzTdHKpN8uBbs6mo39+uGkCGzwPKyF6lW/
 fg9lH48AiUFCqcTOESpLBeA00sfOSdsyDDx48SnmGxhorqcTMgPlXZm9xVCqFozsA9Q6/NyVbwr
 bb00uEP1WSsffkKGVKzMSMOZFfK4LvqgTzrouB/QCIWWCzkNSBcYabccZou/RrchyRNaEq1ybJy
 cz59+S7IljAwtOBWxLA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e45d2 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=rOb6YxiJjmgBbedM/95DcA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7UEPn88DT2afFjeHJG4A:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: e96JpIqmLJW81NgwaXXYjVTTI36NzxvM
X-Proofpoint-GUID: e96JpIqmLJW81NgwaXXYjVTTI36NzxvM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010015
X-Mailman-Approved-At: Tue, 01 Dec 2026 13:15:07 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 11/30/26 17:41, Neil Armstrong wrote:
> On 11/29/26 10:09, Bhaskar Valaboju wrote:
>>   	.device_reset		= ufs_qcom_device_reset,
>> +	.mcq_config_resource	= ufs_qcom_mcq_config_resource,
>
> So you allow MCQ for _all_ qcom ufs controller versions ?

In v1, yes: the hook was installed unconditionally with hardcoded
offsets, and only the MCQ capability bit kept older controllers on
SDB.

In v2 the hook reads QCFGPTR from MCQCAP and takes the
Operation/Runtime banks from the "mcq" reg region, returning
-EOPNOTSUPP without it. MCQ is then only used on controllers that
advertise MCQ and whose DT describes "mcq" per the binding; everything
else keeps using SDB.

Thanks,
Bhaskar
