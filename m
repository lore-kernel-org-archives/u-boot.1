Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C5E606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h4rH2XlM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b8TXmk3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4qVqexm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F161810C4;
	Wed,  2 Dec 2026 13:30:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9fdTDcyOypbq; Wed,  2 Dec 2026 13:30:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 323BB810A1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218234;
	b=Lh8BU/yH6nKab209vfDJw7roZGimfRROJQFnKtwNekt7B416K0ZlLezjIhbO0FzeMVNN
	 SxQX1EoYlNkdNML0nTHexuQbeUKOxBhZl9+CAIC32CfB0EwnU9m1g5/cMF/Jo7k5dLIoO
	 +oSoXFFlxecJJtu/yEPEcXkJ6n5ggLZh3YvJObnag0lOXlUmOtmf5ksrzLVqxj8ihY1qd
	 R9+UaU4IsADeAB4bUrLnWraXR5IrCp4XX6J0BCd5eEXF4Pbm0e37NYiXaTxql6NvE8iYH
	 m9yRC1deceJvk0qTKhDle1aDpI59y5+qTnfm2L4TOeObfhrj//+vtyKxdH6GmQwiiwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218234;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v7cLoZmmUJH+NN0Y5+Uqq06gGSBFq0QF2yMcoZ97fWk=;
	b=P2KE1eE8GL6ZKCTTUFwT7IIA+82pp2R5zE+tXqNm5HJ9nHN5X1zHucBf20nyfqN0RVeO
	 yj3rTahLVR0NdflTWiU8wTcHE8K1m1Vmr4Z1LpllqQvqsk8GI6ETzzkSYNetuVfVQhaGf
	 ijmJzHD/cWsLSocmDTfT2fKrsB48e8bmncINEXykhKuou1VbOOv4tNS5FqchPAGLDDzLv
	 y616XDzgxCUYYJwGANfOxYm9+DxU/qcYZAglo3MLKzprf4RDn0hG3uskp8TfpxvvLGynw
	 mDbOxtcm0pyd45WSVncTeFuOoU+pwoyzZCHrtGGRY+Dl26im+BZWWUgscu/q7PSoHCQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218234;
	bh=v7cLoZmmUJH+NN0Y5+Uqq06gGSBFq0QF2yMcoZ97fWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h4rH2XlM/CnhCbvpJLDtZOI/n89kGHMu6ZQpADC8/vXnk1gpkoP7hX7+rAZOG6Bf1
	 lyN0rZK06Dzng9z80/qc6Faf557foya5U2Fhy0EvmfDBE3eTaszibrylygwI0ATeeB
	 dkOgFJZKW9q/Pn6/V4X36hL5scATx6x11cxGgImHCXBwfXDonONghXJIpKrUoJTIZA
	 jS4hRb9x2xzl9LlWjSYrdJQq51qSUg+X8Dv+psRhnrtHpgibjD3SsX18s5T+JrhEVU
	 rnyricBYUsvFhD5tDXJwj4uUU4lntVgJfgKDfE1jBh032ACN4k4luKeLVZKBg3W6vz
	 cfqCJQ++Y00sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 323BB810A1;
	Wed,  2 Dec 2026 13:30:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC04E2E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CDBE440179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UnzQRL_Vd5qM for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A396D4008B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=b8TXmk3h; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=J4qVqexm
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A396D4008B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:28 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BqGjH672454
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 13:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 v7cLoZmmUJH+NN0Y5+Uqq06gGSBFq0QF2yMcoZ97fWk=; b=b8TXmk3h1k3VBNH/
 LUbuDawgf1ZWX0RNquIP01Y85xn5HwdhLI4y8EYX8hvGHzS8I0ED4A7MG7Hg2iUP
 s5lEN8TtSKC9d4hIQhFuW1rX960v6oxlyRq5ogfQEY/5Km8XpZFwviddMOdhvCF4
 GuUvAgeJ2fS3dPQ6HUR4rW4kNbx3AYzATKU/H73tbdcxlsDPHgP/q/9O5n0wuv3j
 91Fc3hqbzwajomwzj5496djrsBzoJUA37DrWtKp5aSq5J7z0S6MmS8ugEtCTnaK8
 hVPQhdoT1H0qpPJCq7wk/d8O33LpI9+04HseAoqmHFGdm0f4/dCJBCsxR7M06nRz
 EFkeJA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3r8v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:28:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33bf1d17dfeso1191725eec.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796218106; x=1796822906;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v7cLoZmmUJH+NN0Y5+Uqq06gGSBFq0QF2yMcoZ97fWk=;
 b=J4qVqexml+tbK9YEmV9lFwQ0dcbJrgqX5unonr5KpqUIHb+DWzCthYx5QotxclLK2O
 kAWmGvOQh17+UnlWeYucIbYcvGvWo2TUFPn1XcDqqtxqWR5nzqKGNLHVusyxZgBk4nqZ
 O5VpqZjQ945Fm21UgHf7Qn1llOk01gGu9usrS2AK4MdU9UF3QHCUJLurg0Gn1PlYQf3o
 5nidvOajPILnaLpJnMtoQJRBfoId5NZnvPSn4DKUw1caiff37YfDRhOC8xn/OWSwLaYM
 fjhstyOgY+AY2ZteFKjlg4uh7oWt2jxBjEb+RGxUuAQ7+wMKjrGA0+ZjRm3yfgDZk2BU
 KYzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218106; x=1796822906;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v7cLoZmmUJH+NN0Y5+Uqq06gGSBFq0QF2yMcoZ97fWk=;
 b=F37fjYadiqUsV5b7ggbLkyJdi3NNKSgUZtSlN9XoPmZEt33eaSoSOkfkPw2qKTjOJB
 8/bNu6Eo7O5R+YDfCAuW16PAHHC4Mx58V3vqeBp8qM0pKiXwxTRyPcdMmajG8P4fok/f
 CQJpsfjR4qh1y95/PgrL+CR6hWg2AuWzNb1Y9/8nN5oZfBA5iTHJjVpDNMTM+3WkzUwA
 hdWFuTLmf5RHqLSmgdmajnKKY7ZxXsicWAXDTgdeyAa6WrQITU196Sh4MQxJMcwPkXKr
 muowzUd+kAuDiUmlcVy/VXkDE6KYTQetpbyKhTXa1DE/4pOoH8x468mY/XA+tpMoIsO3
 5f0A==
X-Gm-Message-State: APuU4Z9sjjbb3UkgugDTXf2QxPV4tfRLgLUBTG+yJHOCF2mBuUes0DDX
 /huG27IKpUYQfU2GLwHB8rBo1FCOEfBZuMD5kkz5IlGeWNVqRlVvnj8E1TjyN96fe7+kj04ascz
 v3jh75ihgPrB3OugbBwDxKMRCfBWVsR//tM3Bu7J6SyKR/gs/YJzUt5CX06rpDWBMeCyblzA=
X-Gm-Gg: AZFdTZep2GxIuoGN2wQ6Z+sBV0dbIu5cruWHhAgyowZtct8jkiq+J6y7Y/cOXukGQZY
 9crW+FZZiIDE5PgFpD7wJbkOiWxbaArFObaPS1QX+Y3C8DQ6MUDjuOF992KCSZyVW2WgMDfixaK
 25+a4iz8J2keRB1bhLzh1/gjgUmv4x2GGpII+ujEmwb9AH/azEaidfsT+x+unpHOhuU43scHJuh
 7UL5j+MLWe6tplluvEiQpnKiRID7Q1CZn28DPIw116w+oZW3aYOJO9It6atNKqgpGcaKVU5PQAp
 3sWUT4BTT4ocPnn+bSlCMhHIU3B3d4/9b/nzMtctUDInwNOSwbu+GmdP6z+evSMSSRGm/dbiAan
 6e4t3wej3AvGMF0cuSi14ARuX0PyXKCUoHyxkLFqyZeD3cz50hvfub8WRkMsMZj98oyaSIKAVeI
 o3B8vCb2HeSg8=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id
 a92af1059eb24-1b556850c86mr52015245c88.1.1796218105574; 
 Wed, 02 Dec 2026 05:28:25 -0800 (PST)
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id
 a92af1059eb24-1b556850c86mr52015200c88.1.1796218104875; 
 Wed, 02 Dec 2026 05:28:24 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm116347684c88.5.2026.12.02.05.28.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:24 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:27:46 +0000
Subject: [PATCH v3 3/5] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v3-3-b24e163aa980@oss.qualcomm.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
In-Reply-To: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz_Majewski?= <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXy5SZKjGnhQrD
 kotvwYyk1eCq+TiGMaJKUqiAyq6K1hYr/EDXLky/1gV1OplSKU277l1MVhjXCza/Ve8VVArDdoF
 trhSWwf67EYyyN/6EutfUKuwB08/QGo=
X-Proofpoint-ORIG-GUID: SjTxjp7IBKO9aa8o7dWBU_pg1pvoMeNb
X-Proofpoint-GUID: SjTxjp7IBKO9aa8o7dWBU_pg1pvoMeNb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXw7FUNrjBn5J9
 z7ADWwoR9DmfaSPX6B6N10Jer8ETbKt0Jw5jEXD8mpEKXScn0EQtYgF9Gq+5eYDM/CQmZplQpY5
 dNwQ5eZ/iXCnczQlZGVdjts4+Bklm7tiMTUWMFtecMQPWBEoYrl6VuDzFj1FEprunE2uWUCdvgZ
 OUKu5hUQwjJ8CLXe4YltWUV3uDLAg13e8LwYgqjuuRfgv/VPLu0ghYazdTXEy/AsGaSXEapJJn+
 3+BUvFeN9E0Ts4Ww2DNUzr+zQ3gXEWM9CKXtEqXUHC1mSCuUhDDtMhOitNQ8nz8ORcI4oRSgokK
 qLOks9ovLzobmwsJBpvOaZuChcqWzK4vg4Su6PWR4gUipBHqNaprPUBuAXfa/a2pJWTOQSAaoX6
 b9mbITiD4Qg3fNFemEphwr6c7vNjItLAvlDgkwqDlmerNt5dUE5g6GH+V1kk+b2O6eINvACmCm3
 3/iAKZkOY7HqWdhK5zw==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b101cfb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=GRHn_8oaOfHl6Rs4btwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020053
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:13 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add ufshcd-mcq.c/.h implementing the generic MCQ submit/poll/complete
path: ring allocation (ufshcd_mcq_alloc), programming the queue-0
SQ/CQ config and enabling it (ufshcd_mcq_make_operational), submitting
a command and polling the hardware tail/head pointers for completion
(ufshcd_mcq_send_command), and reading back the OCS of the completed
entry (ufshcd_mcq_get_tr_ocs).

Like the SDB path, the completion poll watches the interrupt status
for UFSHCD_ERROR_MASK and fails the command at once on a fatal error.
After a timeout or such an error the command's CQ slot is left
unconsumed, so a late completion would be matched to the next
command. Instead of risking that, stop SQ fetching and fail every
later command with -EIO. The OCS is reset to
OCS_INVALID_COMMAND_STATUS before each submission, so a command that
did not complete never reports the previous command's status.

Add the SQATTR/CQATTR/MCQCAP register fields this driver programs, and
export ufshcd_cache_flush()/ufshcd_cache_invalidate() so this driver
can reuse the existing cache-maintenance logic for its own SQ/CQ rings
instead of duplicating it.

The driver is built only with the new CONFIG_UFS_MCQ option; without
it, ufshcd-mcq.h provides stubs and the core keeps using SDB.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/Kconfig      |  10 +++
 drivers/ufs/Makefile     |   1 +
 drivers/ufs/ufs-uclass.c |   4 +-
 drivers/ufs/ufs.h        |   2 +
 drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
 drivers/ufs/ufshci.h     |   7 ++
 7 files changed, 284 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index f174ca0841d..c7aa1b9984c 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -8,6 +8,16 @@ config UFS
 	  This selects support for Universal Flash Subsystem (UFS).
 	  Say Y here if you want UFS Support.
 
+config UFS_MCQ
+	bool "UFSHCI 4.0 Multi-Circular Queue (MCQ) support"
+	depends on UFS
+	help
+	  This enables the UFSHCI 4.0 Multi-Circular Queue (MCQ) transfer
+	  request path, as Linux does by default. It is only used on a
+	  controller that advertises MCQ support and whose vendor glue
+	  can locate the MCQ register banks; all other controllers keep
+	  using the legacy Single Doorbell (SDB) path.
+
 config UFS_AMD_VERSAL2
 	bool "AMD Versal Gen 2 UFS controller platform driver"
 	depends on UFS && ARCH_VERSAL2
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..d78798a1c2f 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -4,6 +4,7 @@
 #
 
 obj-$(CONFIG_UFS) += ufs-uclass.o
+obj-$(CONFIG_UFS_MCQ) += ufshcd-mcq.o
 obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
 obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 1fb1b4bfae2..b922012b740 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -757,7 +757,7 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
  *
  * Flush cache in aligned address..address+size range.
  */
-static void ufshcd_cache_flush(void *addr, unsigned long size)
+void ufshcd_cache_flush(void *addr, unsigned long size)
 {
 	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
 	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
@@ -770,7 +770,7 @@ static void ufshcd_cache_flush(void *addr, unsigned long size)
  *
  * Invalidate cache in aligned address..address+size range.
  */
-static void ufshcd_cache_invalidate(void *addr, unsigned long size)
+void ufshcd_cache_invalidate(void *addr, unsigned long size)
 {
 	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
 	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 8f95b88ccdf..0be25506511 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -848,6 +848,8 @@ static inline void ufshcd_rmwl(struct ufs_hba *hba, u32 mask, u32 val, u32 reg)
 }
 
 int ufshcd_probe(struct udevice *dev, struct ufs_hba_ops *hba_ops);
+void ufshcd_cache_flush(void *addr, unsigned long size);
+void ufshcd_cache_invalidate(void *addr, unsigned long size);
 
 int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
 			   int desc_index, u8 param_offset, u8 *param_read_buf,
diff --git a/drivers/ufs/ufshcd-mcq.c b/drivers/ufs/ufshcd-mcq.c
new file mode 100644
index 00000000000..8af830769ab
--- /dev/null
+++ b/drivers/ufs/ufshcd-mcq.c
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ufshcd-mcq.c - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Allocates a single SQ/CQ pair (queue index 0) and drives it with a
+ * strict submit-then-poll sequence: at most one command is ever
+ * outstanding, so there is no need to track multiple in-flight
+ * requests or use interrupts - the hardware tail/head pointers are
+ * polled directly, the same way the legacy SDB path does.
+ */
+
+#include <dm.h>
+#include <log.h>
+#include <malloc.h>
+#include <memalign.h>
+#include <phys2bus.h>
+#include <time.h>
+#include <dm/device_compat.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/iopoll.h>
+
+#include "ufs.h"
+#include "ufshcd-mcq.h"
+
+/*
+ * Submission/completion poll timeout, ms. Unlike the SDB path, this
+ * applies in every power mode, including SLOWAUTO during early init:
+ * a command that never completes must not hang the boot.
+ */
+#define MCQ_POLL_TIMEOUT_MS	1500
+
+/* SQ stop poll timeout, us */
+#define MCQ_SQ_STOP_TIMEOUT_US	100000
+
+bool ufshcd_mcq_capable(struct ufs_hba *hba)
+{
+	return (hba->capabilities & MASK_MCQ_SUPPORT) &&
+	       hba->ops && hba->ops->mcq_config_resource;
+}
+
+int ufshcd_mcq_alloc(struct ufs_hba *hba)
+{
+	hba->mcq_depth = UFSHCD_MCQ_DEPTH;
+
+	hba->mcq_sqe_base = memalign(1024,
+				     ALIGN(sizeof(struct utp_transfer_req_desc) * hba->mcq_depth,
+					   ARCH_DMA_MINALIGN));
+	if (!hba->mcq_sqe_base) {
+		dev_err(hba->dev, "MCQ SQ ring allocation failed\n");
+		return -ENOMEM;
+	}
+
+	hba->mcq_cqe_base = memalign(1024,
+				     ALIGN(sizeof(struct cq_entry) * hba->mcq_depth,
+					   ARCH_DMA_MINALIGN));
+	if (!hba->mcq_cqe_base) {
+		dev_err(hba->dev, "MCQ CQ ring allocation failed\n");
+		free(hba->mcq_sqe_base);
+		hba->mcq_sqe_base = NULL;
+		return -ENOMEM;
+	}
+
+	memset(hba->mcq_sqe_base, 0,
+	       sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
+	memset(hba->mcq_cqe_base, 0,
+	       sizeof(struct cq_entry) * hba->mcq_depth);
+	ufshcd_cache_flush(hba->mcq_sqe_base,
+			   sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
+	ufshcd_cache_flush(hba->mcq_cqe_base,
+			   sizeof(struct cq_entry) * hba->mcq_depth);
+
+	return 0;
+}
+
+int ufshcd_mcq_make_operational(struct ufs_hba *hba)
+{
+	dma_addr_t sqe_dma_addr, cqe_dma_addr;
+	u32 qsize;
+
+	sqe_dma_addr = dev_phys_to_bus(hba->dev,
+				       (phys_addr_t)(uintptr_t)hba->mcq_sqe_base);
+	cqe_dma_addr = dev_phys_to_bus(hba->dev,
+				       (phys_addr_t)(uintptr_t)hba->mcq_cqe_base);
+
+	qsize = hba->mcq_depth * MCQ_ENTRY_SIZE_IN_DWORD - 1;
+
+	/* Submission Queue base address + doorbell/interrupt-status offsets */
+	writel(lower_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQLBA);
+	writel(upper_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQUBA);
+	writel((u32)((u8 *)hba->mcq_sqd_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_SQDAO);
+	writel((u32)((u8 *)hba->mcq_sqis_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_SQISAO);
+
+	/* Completion Queue base address + doorbell/interrupt-status offsets */
+	writel(lower_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQLBA);
+	writel(upper_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQUBA);
+	writel((u32)((u8 *)hba->mcq_cqd_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_CQDAO);
+	writel((u32)((u8 *)hba->mcq_cqis_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_CQISAO);
+
+	hba->mcq_sq_tail_slot = 0;
+	hba->mcq_cq_head_slot = 0;
+	hba->mcq_failed = false;
+
+	/* Enable Completion Queue, then Submission Queue (queue id 0) */
+	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_CQATTR);
+	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_SQATTR);
+
+	/* Throttle max active commands to the depth we actually allocated */
+	ufshcd_rmwl(hba, MCQ_CFG_MAC_MASK,
+		    FIELD_PREP(MCQ_CFG_MAC_MASK, hba->mcq_depth - 1),
+		    REG_UFS_MCQ_CFG);
+
+	/* Switch the controller's data-command path over to MCQ */
+	ufshcd_rmwl(hba, MCQ_MODE_SELECT, MCQ_MODE_SELECT, REG_UFS_MEM_CFG);
+
+	dev_dbg(hba->dev, "MCQ operational, depth=%u\n", hba->mcq_depth);
+
+	return 0;
+}
+
+/*
+ * A command did not complete: its SQ entry has been consumed but its CQ
+ * slot has not, so a late completion would be taken for the next
+ * command's. Stop SQ fetching and refuse all further commands rather
+ * than risk matching a command to the wrong completion.
+ */
+static void ufshcd_mcq_fail(struct ufs_hba *hba)
+{
+	u32 val;
+
+	writel(SQ_STOP, hba->mcq_sqd_base + REG_SQRTC);
+	if (readl_poll_timeout(hba->mcq_sqd_base + REG_SQRTS, val,
+			       val & SQ_STS, MCQ_SQ_STOP_TIMEOUT_US))
+		dev_err(hba->dev, "MCQ: SQ stop timed out\n");
+
+	hba->mcq_failed = true;
+	dev_err(hba->dev, "MCQ: queue disabled, further commands will fail\n");
+}
+
+int ufshcd_mcq_send_command(struct ufs_hba *hba)
+{
+	struct utp_transfer_req_desc *sqe;
+	unsigned long start;
+	u32 cq_tail_slot;
+	u32 intr_status;
+
+	if (hba->mcq_failed)
+		return -EIO;
+
+	/* Never report a previous command's status for this one */
+	hba->mcq_last_ocs = OCS_INVALID_COMMAND_STATUS;
+
+	sqe = &hba->mcq_sqe_base[hba->mcq_sq_tail_slot];
+	memcpy(sqe, hba->utrdl, sizeof(*sqe));
+	ufshcd_cache_flush(sqe, sizeof(*sqe));
+
+	hba->mcq_sq_tail_slot++;
+	if (hba->mcq_sq_tail_slot == hba->mcq_depth)
+		hba->mcq_sq_tail_slot = 0;
+
+	/* Make sure the SQE write lands before the controller is told to fetch it */
+	wmb();
+	writel(hba->mcq_sq_tail_slot * sizeof(struct utp_transfer_req_desc),
+	       hba->mcq_sqd_base + REG_SQTP);
+
+	start = get_timer(0);
+	do {
+		intr_status = ufshcd_readl(hba, REG_INTERRUPT_STATUS);
+		ufshcd_writel(hba, intr_status, REG_INTERRUPT_STATUS);
+
+		if (intr_status & hba->intr_mask & UFSHCD_ERROR_MASK) {
+			dev_err(hba->dev, "MCQ: error in status:%08x\n",
+				intr_status);
+			ufshcd_mcq_fail(hba);
+			return -EIO;
+		}
+
+		if (get_timer(start) > MCQ_POLL_TIMEOUT_MS) {
+			dev_err(hba->dev, "MCQ: timed out waiting for completion\n");
+			ufshcd_mcq_fail(hba);
+			return -ETIMEDOUT;
+		}
+
+		cq_tail_slot = readl(hba->mcq_cqd_base + REG_CQTP) /
+				sizeof(struct cq_entry);
+	} while (cq_tail_slot == hba->mcq_cq_head_slot);
+
+	ufshcd_cache_invalidate(&hba->mcq_cqe_base[hba->mcq_cq_head_slot],
+				sizeof(struct cq_entry));
+	hba->mcq_last_ocs = hba->mcq_cqe_base[hba->mcq_cq_head_slot].overall_status;
+
+	hba->mcq_cq_head_slot++;
+	if (hba->mcq_cq_head_slot == hba->mcq_depth)
+		hba->mcq_cq_head_slot = 0;
+	writel(hba->mcq_cq_head_slot * sizeof(struct cq_entry),
+	       hba->mcq_cqd_base + REG_CQHP);
+
+	return 0;
+}
+
+int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
+{
+	return hba->mcq_last_ocs & MASK_OCS;
+}
diff --git a/drivers/ufs/ufshcd-mcq.h b/drivers/ufs/ufshcd-mcq.h
new file mode 100644
index 00000000000..1525a21d6c9
--- /dev/null
+++ b/drivers/ufs/ufshcd-mcq.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * ufshcd-mcq.h - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __UFSHCD_MCQ_H
+#define __UFSHCD_MCQ_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+struct ufs_hba;
+
+/* Minimum ring depth needed to let the SQ/CQ pointers advance */
+#define UFSHCD_MCQ_DEPTH	2
+
+#if IS_ENABLED(CONFIG_UFS_MCQ)
+bool ufshcd_mcq_capable(struct ufs_hba *hba);
+int ufshcd_mcq_alloc(struct ufs_hba *hba);
+int ufshcd_mcq_make_operational(struct ufs_hba *hba);
+int ufshcd_mcq_send_command(struct ufs_hba *hba);
+int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba);
+#else
+static inline bool ufshcd_mcq_capable(struct ufs_hba *hba)
+{
+	return false;
+}
+
+static inline int ufshcd_mcq_alloc(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+
+static inline int ufshcd_mcq_make_operational(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+
+static inline int ufshcd_mcq_send_command(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+
+static inline int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+#endif
+
+#endif /* __UFSHCD_MCQ_H */
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index e06911f292f..6453464b043 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -119,6 +119,13 @@ enum {
 };
 
 #define SQ_ICU_ERR_CODE_MASK		GENMASK(7, 4)
+
+/* SQATTR/CQATTR bit fields */
+#define MCQ_QUEUE_ENABLE	BIT(31)
+#define MCQ_ENTRY_SIZE_IN_DWORD	8
+
+/* REG_UFS_MCQ_CFG - MCQ global config 380h */
+#define MCQ_CFG_MAC_MASK	GENMASK(16, 8)
 #define UFS_MASK(mask, offset)		((mask) << (offset))
 
 /* UFS Version 08h */

-- 
2.53.0

