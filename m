Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B9E606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VnczGV5p;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwx6PMOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg7CkZ1K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D237A60768;
	Wed,  2 Dec 2026 04:59:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JvUxdMmoBnQ6; Wed,  2 Dec 2026 04:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 131E6606A7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796187561;
	b=CT0vas/JXmNwBvRRDx2XgLoI7IePeof3UaPVchpXcQn3QrpZyIgHWRQ6cKBKjGyzId83
	 ToEB75yLPL5ZaP4JQfmxbMIX6IFSuRbbZUjX0X7j6RLmN7/2QIlCcXWtAHWOcHLmqAxIa
	 IPFbgaDnliUDuzWRxbV7WWOVoKXzYUemtasRYfYEU0+KkbbYvseerHid6sUN82zygDNsN
	 b5IMJaB6Y8aKM9WwSLqwJ8lLmyjvC53iH6bpndlk9lXmDuqbKPYBZ0Oa1MIkVdaWkzQoI
	 08gecULI86DbNhcNe6nXct/8AVwPahNo2AJSJfossEyCLnURq67OQ5hSPq7zBJdtibQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796187561;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
	b=TquZnsh2ldl+F7WiQXpTAowGtRvdIKWpo2cHpg0QYXO77/moaXmgcl0mJAe7sqkvcMy0
	 nUwuNIEJ6wWuZVQhZsYHRwAg89an3ETF0inNl72eMS1N5Lqsbh9UehlbF6DL3vQlGj/KE
	 ZaU9O6i1jcfkH7GNhyl84Hmwjro7llx7jap6xvxkXz0RpoNS/lVTfVj2z+X1vpXPe8yJ9
	 SYuGwcMPqAknrAqDX5MyyfDZDZU008ttwc+q6kKJtK755e0hgj7RMDNCJQQZ4TCtbmuO1
	 IR2JtgYbaWeM4FCHt0ghQgPruZ8VURXqDGxMoMqp8MD6AwLtwE5eBTE3JHHzX4X8L/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796187561;
	bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VnczGV5p36Q0pL0VX8f5MP2ozddudzKreFNPQePRRN7+BMfIV9joHbG3/uDTM8xnw
	 7MX4J9JSo11eKnAPKk7pRU1FD2uowsDe/gm42rby6g7NsnV4oOaisIFUiX8FMmSAnS
	 LcHk/h/27ZOtS8XlA2KUeRjcYUkWXaIpjMPehcf+s461DFQ2aRAe0n+/Y/vYJVBTta
	 nhfGiAIZxJEWMvrTO2oEDpcGBKOotRqp0MZUOFZG17iOIQXZjsxOpVIS0W0+fTuWZk
	 0n/sNiT7GHCzBAZb4OZNOHeuvIzPte++Fek0UFD9FGMEBiJn3lNJ61p2dz6znOcQSj
	 h1T3Bf7j9JMSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 131E6606A7;
	Wed,  2 Dec 2026 04:59:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D97572FF
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB24280C84
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VFKQhXiZtgcg for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:59:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3ABB880C53
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwx6PMOE; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Jg7CkZ1K
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3ABB880C53
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:18 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22u7wC3584045
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 04:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=; b=jwx6PMOEBVkEe9RH
 CRxeSwTuipU3T4fRZNIYev2WTjoAZIXSLiwFQeaME9TbZkO86Qm3liO98Ejj5xev
 VeUNigk3uXjZfFzUOxfqyv13N/sxvVw/i9YeeRtseOKsQtqGzpZ8ME/e9SJ7oA+e
 NhGcttFQliwNNARTFLT6mvgmxCIksKHNMUeP5PLw394Fp6UeAw+ipfhjg3ANScUn
 j/qXZ+6cgJTgUvqx6zVQjRI2omb89mMRCDPwAUA/nANZKHqxhGwuUfzIpvHGkYlB
 lI25gMhgJFsT0CvffVqWyGIAQbTU8RtqYFaWQoR1+jFELogRnSlNQuuxdLI73t/R
 fEYD6A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vjgpr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 04:59:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386ad819860so9414034eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 20:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796187558; x=1796792358;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
 b=Jg7CkZ1Kgja5dYmpOq9WbH81wWPkMKUMVZIGZcs4t7SC0BSJaUY9vjpEJOt1ORezG4
 JwKerPj1quQNwFeSAZckVllv9l+v2aSINuWQnNJVnJEs2h3+zujpdH9flHnd90sWMX+T
 ZWynGDczJOdq1tTpnUaOvhl29bueF96EmKMXIGEN4uxi780MjRXMpUFBOUl08lzrSelt
 E4oDQyNCiBOApH9STnY++aSguI9gtwGmUEKZijBJvaqum8XMm+hoYITpO6nxxjF6O434
 drMnxiSfwV5jWamN463ciSj2avZy+2u5FGQ/vtLxf7lBgnYsqyPVgq7hpyiOrQCOlLKM
 xVog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796187558; x=1796792358;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2LpQZns7oS9hev2pw8G3QH71f6wBwqh2h5V1jlvBq8A=;
 b=uMtOP11MgRllztVv8bREqx0/BaXSNNIHj3/BvNG6gQJgN+7giphYqxZyyUrRTelfmi
 6zrS6GN61T6dED62Y4QphcvaJxm1o9vbc42Ya/xC6Js+AB6Yl7p3DppK6epqzXJ1lMOq
 bxaSMr1zH4+LQp2w0GRMEistVvJI+20XkykvJeg5BRzeJcVNDRUXJ5Q3M0NemIcvnQPx
 f08A0YP5H4g+mI3sNVkH8IOnYo841v3lxe5LE7vF1Dh4BlwCVobMJfhC5zgBrML1pDaZ
 7VduItA4XkFAoStmiS3PkEwLnA7E2JsX2o+XmKxhpbcRHB2StmDHju90GTuzBGq86MNJ
 +p8A==
X-Gm-Message-State: APuU4Z8dE6v6jAjQPTlAtpmWPpSXoVsHID1JS8YWU5NIWU+IKbxfsucf
 PG6ch60mEq+7bTAxTXOt9/OBeGcCJl/huJIZHbnMe9tpRK47SDu9+LJt1Lx4x9yay+hswa0wqR3
 1IPDzU8dVdyJB8mMAdhaKgAzY7aSNHVcIlU1BlFlxNIPvcpuDnkynSOKm6BG7k8IHUgUVn/E=
X-Gm-Gg: AZFdTZeftwJ/Pgx6UPL91cKMLKi2pwxigXg9af9n6ZNZpyK84/DMH//fWQf+bkLynKj
 1UZO44UCMqWrYG9xkKAcPJK7eV2osZ9NmPRMTHEY2RGIIst2UX3axqiDBK0CLuiWBAbrvtiKao5
 rjcl+rBiCZVoNw6l16kXGeuRs4Xd1+2bJunN8M7sfZVm7mh0mcqF7cTIqwU+13RwuiHLWUsXo2B
 0d61wOWPLwOppZG9fJ5jCfu+kU+dL6bVxiaIB1vza+sDHhjxjkznDVvpzm4DaU9pdofjNmpcYF+
 feBzCsGRsDnFnhscSlg19ZaaL0LSGtF41j9e+S8A42idNNOsDYu8XzjsfGq6tXnW3xiFehjsnkD
 NIL2MNuZuW2k4YHD7QRh8TtMtaGHVoDmj/OfG0e2NLZa2REFxQZqBR6Ww+TjrCiSaAp0DfVkf7C
 tP93YorcguFk9O8fraVVqr+ekabGbJjQURo62FEbzVHp3C9/pu7A/bqYbRbfsoG9yBjOgh9CC8+
 anD6w==
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id
 5a478bee46e88-3856fb58443mr42537439eec.29.1796187557623; 
 Tue, 01 Dec 2026 20:59:17 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id
 5a478bee46e88-3856fb58443mr42537416eec.29.1796187557147; 
 Tue, 01 Dec 2026 20:59:17 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566fdce48sm121634180eec.14.2026.12.01.20.59.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 20:59:16 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:28:49 +0530
Subject: [PATCH v12 3/7] arm: snapdragon: Add CONFIG_QCOM_SNAGBOOT_MODE option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-snagboot-v12-3-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
In-Reply-To: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796187532; l=2090;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=HDT6nlNzMV60Nkj697eGdFKxp9miZYatOLk6bMiFlag=;
 b=HwyR24+sduAwIvvZXgr9yIp+no6c/l+tLgZKZzDMCQWTkCQzCNpJmlrLuhBCyL7vVFSucoaFG
 SlvXOOE1EghC4bZSKbzG01PKNK1A7wECqvExp0cxfuKrwfMhNhEojJb
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX5yGeYWQwqtr3
 EJyaI/LiGMsH/pkGVuzWf8i+K2P4qviF8Tk/dv45m1URrthRf5uIjR7XwfXP1yfkGpQJWtIf/ta
 6Bupe+pMAVPYjBivDi7JfExIwX9yjD+LWHqMvqgDWS8l1e0PBOOaWWxrPgSNL2SC6AKJ7jmOfTv
 sCcg40LmJI4awJ79QLfkv3VN0o0hXYjDrFoMwdStWtaitM0T3TRVy8G5dddqd2PsmnDH5o7MKud
 xvYdNm9ku4px4spElJVtXA7dpK1h0FHtZxsF/S7jX4ZLU3QOf6gdobuuDGiSZXTx18nY/FdnhHx
 y6CbUxBDzE+Jy/8slWt3zdcheIWdBdS1EuyAg1Nl6MVjYy7C1713v7ug6ewqHXuOYLB5Gbp5EED
 EO8Ch7yzFUd+cYvwwL98Wpl5kKNJz3Ty5SRpCFV5/l4H4xjQMGpoUsdZ9Oiw5inmHK/9Dn1QhI0
 9v5B5jPbnOx0TQQLqAg==
X-Proofpoint-ORIG-GUID: jl9HCURqozKa6gqnOEg7ho-JwJ5zieG9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX46mMptD3awgk
 YPU0mswvuAwYyrXj6orSf58WwZXMlACmu1KptidhRzsdnX1QUQnGb5WNCryOypfv3GhOSkAaTA5
 D4G5DfLbpmZHRlDqGXgzt3cqs2gDjgM=
X-Proofpoint-GUID: jl9HCURqozKa6gqnOEg7ho-JwJ5zieG9
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fa5a6 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ISFvD8blF_amzRDVKuIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020019
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CONFIG_QCOM_SNAGBOOT_MODE to enable snagboot mode on Qualcomm
platforms. This config automatically selects the required dependencies
for Snagboot mode.

Add QCOM_BOOT0_SNAGBOOT_MODE as a hidden boot0.h config, selected
automatically by QCOM_SNAGBOOT_MODE. This boot0.h config is for
disabling MMU at the start of U-Boot execution.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v10:
- Depend on ENV_IS_DEFAULT instead of selecting ENV_IS_NOWHERE and
  depending on !ENV_IS_IN_SCSI
- Drop depends on COUNTER_FREQUENCY != 0
- Drop depends on TEXT_BASE != 0x0
- Drop depends on !PSCI_RESET and !SAVE_PREV_BL_INITRAMFS_START_ADDR

Changes in v9:
- Remove depends on !IOMMU from QCOM_SNAGBOOT_MODE

Changes in v7:
- No changes

Changes in v5:
- Made QCOM_BOOT0_SNAGBOOT_MODE dependent on QCOM_SNAGBOOT_MODE so
  it is not exposed to users
- Add dependencies for QCOM_SNAGBOOT_MODE explicitly as "depends"

Changes in v4:
- Renamed QCOM_SNAGBOOT_SUPPORT to QCOM_SNAGBOOT_MODE
- Added QCOM_BOOT0_SNAGBOOT_MODE for boot0.h which gets selected by
  QCOM_SNAGBOOT_MODE
- Document the platform-specific requirements and configs that must be
  disabled in snagboot mode.

Changes in v3:
- Newly introduced in v3
---
 arch/arm/mach-snapdragon/Kconfig | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
index 2c182c7b974..2c6fd78a186 100644
--- a/arch/arm/mach-snapdragon/Kconfig
+++ b/arch/arm/mach-snapdragon/Kconfig
@@ -90,4 +90,18 @@ config QCOM_EL2_GUNYAH_EXIT_SUPPORT
 
 endchoice
 
+config QCOM_BOOT0_SNAGBOOT_MODE
+	bool
+	depends on QCOM_SNAGBOOT_MODE
+
+config QCOM_SNAGBOOT_MODE
+	bool "Build U-Boot for Snagboot mode loading"
+	select QCOM_BOOT0_SNAGBOOT_MODE
+	select ENABLE_ARM_SOC_BOOT0_HOOK
+	select SKIP_RELOCATE
+	depends on ENV_IS_DEFAULT
+	help
+	  Build U-Boot to be loaded in Snagboot mode on Qualcomm platforms
+	  for device/factory provisioning using fastboot.
+
 endif

-- 
2.34.1

