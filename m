Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D02606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kGfKVKFo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lt5LtwCO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2CP+GAI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76941810A1;
	Wed,  2 Dec 2026 13:30:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0YVEVa7z9HB4; Wed,  2 Dec 2026 13:30:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D07D810CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218236;
	b=Bs8PX21DwxrJPEIYNSCGpy0cCqUDHAT//l8521OZPJ0m1VbTr4EIvQvSStfnqoeHVkBi
	 N36whLFB8oUsIGLEu245WM37aE1tkBG//+GAq8gdhGAypFQJv9sS8lSpqHBjrIlNGD3a6
	 xUqB3D3db/nR1Q9ZSF11QVIXtUvoderb/jAmSWLrCYjPUAOJ2B2P8e4ZgFCiL8VxYwZiS
	 s37WRUrA/0BRRgsg3RBhHa6weD4d7/XoFNQxXj7YIXfeWPgP0lo5hT4B/2fxsyQnHnFzQ
	 XM2DDRbCRuQOZKNY9Svv3Wjak+D2pNesjrOO9KL5GDr4+palKWDZtHjb9WBh1NcAfSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xV7uYTxmG+f26Uljnc9TX27f96HKDcaynL+h0Peh+Go=;
	b=jiagbMDgh1gt6ZZTwJemY49Ehmx+02lOvlaXXCuKvd7YTFX/+EPnsAylxf8YSn996Nic
	 jdmKoh3mKHPR5NBnhzilbSiQ6fB1n3FQZZ15s91z194GA9Fxr3lnuv657Q+L325oU2zIN
	 1TpokJq9oZGP2s+DL6/f96zVTyhqwH5/iR3NY7TYtWBa+iYFS/PQsvzgoEGJS63/cgRBE
	 VfyagXmXOEnIqgJQuVPF938/c57nKcPXdUc2WFkwzCpIancVwzBL1ZYaXkQOI5a8bt9Zh
	 eTIyIi49hGhYD1LlIcNqxiRXgzBo8IiU/3HhT72CQ+RTFnFj1bNr4Go2FqOoex5As4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lt5LtwCO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2CP+GAI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218236;
	bh=xV7uYTxmG+f26Uljnc9TX27f96HKDcaynL+h0Peh+Go=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kGfKVKFoXGhz0qovsGV7qbo29ypdnfzLs/D95BXK0NJitsDo9kuCXjmnAeuihHh8x
	 gMcNUDbHsys1ZsvJzegS51Wa+3D38TYql6KjTxCMf1L0zBQpBBqp0Ymdn4iTb5xBtb
	 Pa/SYCVJeLns/P0HAn9kaTjhxXXRffJ6SuPmqkRUjrgZS+ZxlEMcZ2JF4t8rpLbh07
	 jVVnVeXI3x3BpPlhVuWIdzabUXZBmYqZsORv3k2su0amK62cDzjVEDJcV++iDrDmZ5
	 vcRrtTZ6KxfpdBEU9IuDJZDAP1yEZrzG6J76PWsL3CAn+rJgCt5QwZN44oqWkYTgDo
	 tTJHeGZfyZi/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D07D810CB;
	Wed,  2 Dec 2026 13:30:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D018B3C0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C280980956
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EzU21ry4Xgfo for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:28:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A5918082F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=lt5LtwCO; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=d2CP+GAI
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0A5918082F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:33 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2B5GUa4159808
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 13:28:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xV7uYTxmG+f26Uljnc9TX27f96HKDcaynL+h0Peh+Go=; b=lt5LtwCOLUs16Bfk
 vDwhFCB75KvevVmceKipR7SbZ9S2TWI82xeF5NVWyZ9EZmUuYe20cAEUKFl2F3sJ
 yem1dLQIP5QYpmLsG6C0/fA54z4qnwBQHWv/w55QMXtaHU7eTQdgPD6D89jqrjh/
 ck0fNriR2OfmAXwSkxpmt7h5LRe3GfXyVMGQbW1bb6rPC262F6YB1zi9GjyItVFn
 JnhRl0Us8h/emn0o8DgKnw17bNIEyBBclxz84FsPAzYPR2p3lB5w9m8GzXSF9SEO
 cdKBhvgQSpAdIpEuV02hoXFORKGQ/NKRZ69NwyhdfFkgq05+CWoUaJG/rg+okw90
 a0oQMA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0fvh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:28:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3847a8f4e77so1782809eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796218112; x=1796822912;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xV7uYTxmG+f26Uljnc9TX27f96HKDcaynL+h0Peh+Go=;
 b=d2CP+GAIn/KJKugkgW00C+h56UBgeoZ2gsmKGNh2AzjaBscDRvkgOK0chj9F31Vem+
 EM87+D2JUi0oJn87qNH3XqpKeixBc66w/ZwD/gOgGd18vm8idh6UeRmq9mO2bau/FjJX
 tEy7l9jloHgmK5Griex2JpFN4zR6hEGdP+b48Yj50CIZeHFnAitMexkhG1EQdjwZ97E1
 b4zoNSLCdxjwhHLoBp3RPxvu7jSbT7kYnAQjVn7BekyQAo54iiaRvxg5deN5jb34qE7R
 pm3s8oAlYO1ERO25yKbjLkqoP6Xui4AUwkAWYCBl8ISU1clMA75sSwa0BS5JUVEtVsqq
 d/zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218112; x=1796822912;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xV7uYTxmG+f26Uljnc9TX27f96HKDcaynL+h0Peh+Go=;
 b=rvmOY280wiYMs+qXVxkc9s/WkW1GvK/zyX6O5ep6uqL456jL88gquXa6XN0dfLEuDi
 3aJTvGD8v5XJGXCHuyl4xCHmC6vTkNNTyG9YIDz1G56Utu3HtqrkSetWDUs60R/PJm0V
 k+tMUMITV1+JApxaHlovgPtDuy/OXGStqKmSERVOAnPfXli4RXHnYI14sS5Q3sWViQbR
 mIlwtQTEsUUxMjZtEhbnB+kNLwkHz9cR0ygepaDvFnZMSCZ/ItDWzWi14MqveRIOa3sd
 4FDDt03xfohM49+seRtEQWL/aH6g58pZN1kTM4/+CGgtpjex8Lod6Kx3/EvxWqkJ92/q
 u5mg==
X-Gm-Message-State: APuU4Z+TvJcSvPGXX18Dy4kmKlDvbQeb5FIwOms2fPIfV/oLOy6aCRN3
 x6EVlEfObMcuBH0av3CXa3LwlqLts35NzYc4ynhebq3TjL0OKo1GyWn+pHUI9tH2Zpr9xI7xCVn
 AWla+wBeh0/U1psh2PumwxbuKfEw+VGPL+WzZX5v9eyuPYQ7Y2/uRZCV7oEvNzHqVPNrGg1c=
X-Gm-Gg: AZFdTZc8ZZWENCT8DUvd3DtOGLuDiCZ48H5xo8BEI48+BTgDS3gUMrY44wrdBKKNjPZ
 5LX+Z9zkbGf+BWxWu2zdEoNUI9348xFItSIrh5+FqjO8uTCvP2TS6NhcKL/LxdMarpxR+WGD++T
 6D76QfYmeu7YAYq+LEt8RRPi4HfQTyYeTxPFY21S6gHX1R6HJhzbT4aiRaFeVp+hibPKQJ/1yIF
 HyntAvf7ByNmOISS9S5xCkQd6RpzKSgO+Pt4xgIuKtFw/Lqfd844jyRWKbSf56v6q9R881/4Uiq
 w77pUEN5NQU8TPOLvcAqR+DIBEp1348OYCJ6yVG79iimORq/PL2B97MX3hV9HZCCwTYDahbuHHf
 QTGk6A3TBU6m6V2cvA0vEOw6E6Tf/lrXS0DZ0Shib0Y5Gu/HddlYTvNdiP0ziQTBa0azxhQCm3S
 AEDwEixXtRv8w=
X-Received: by 2002:a05:701a:cc90:20b0:146:ffa9:2117 with SMTP id
 a92af1059eb24-1b5697a0445mr51571887c88.1.1796218111836; 
 Wed, 02 Dec 2026 05:28:31 -0800 (PST)
X-Received: by 2002:a05:701a:cc90:20b0:146:ffa9:2117 with SMTP id
 a92af1059eb24-1b5697a0445mr51571844c88.1.1796218111188; 
 Wed, 02 Dec 2026 05:28:31 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm116347684c88.5.2026.12.02.05.28.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:30 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:27:47 +0000
Subject: [PATCH v3 4/5] ufs: core: wire MCQ into probe, operational setup,
 and command path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v3-4-b24e163aa980@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: G1qqiPFItSWuYAZ6uUkpwIiZghfblhf9
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b101d00 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JBHy7aT8qoMhAYvMQ38A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX0MfoUSdHFKZw
 p9pDa/B8gVPAgWPZTkGzFF+Uj5zp/SbgyVRkqyunAzuLgcisFuheJHF+LljK07EY0ENlwX6YEvT
 oscD2sgx0H6nKv0NnfWp3S3+GySxzTIrIrVqh7oSiOyqzThMwrgkonisVDtWUBvDsO4UcGp2wvk
 Y/6GEuSJfwIG9VuhqxCWqp6LPHg0USjUI6ZpIxd0b6YqSfIF3C2mBzeNp8Qo1nAmba5JFaIfyWv
 g8dFIM7YVDA+6G2JFRhZFqLP4zlwiz6i2PKJw869uuYID1GQK2l7UMlzVOL4ZLQ3e7FdR++Yifr
 jnJc4PnDOemsr3Evc5TRJyiOKMeeoz6JUOLpVAEFSPp8r7QsFqVRh1ZUU8pSc6zjgLPsOBx+rhw
 6fk8lwXyMvtNcccm2lXRImFVRTYA7XugE7ZypfX7MRROLRgqJxhimeMRo7WwizyJzEoqIUVF+/M
 CRklWTyY1dDFo8DnUBg==
X-Proofpoint-GUID: G1qqiPFItSWuYAZ6uUkpwIiZghfblhf9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXz1vVK5Kwit6z
 cbdnOjNbqPGXqYR50rDWqWXrP9AoLHKDWS79QcdKhkr9NlGyqpNRr/FdPVWpZOqvvJcPcf6kEzw
 2Y4u53xcXwjvWPdjRgPO1lLbb/BYduA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select MCQ at probe time the way Linux does: use it when the
controller advertises MASK_MCQ_SUPPORT and the vendor
mcq_config_resource hook can locate the MCQ register banks, with no
U-Boot-specific devicetree property. The hook is called before memory
allocation, so a controller whose MCQ register banks cannot be
located (for example because its devicetree node has no "mcq" reg
region) keeps using SDB instead of failing link startup.

When hba->mcq_enabled, route the transfer-request list base
programming, run-stop enable, memory allocation, command submission,
and OCS readback through the new ufshcd_mcq_*() calls instead of the
legacy SDB doorbell path; task management (UTMRL) is unaffected
either way, since MCQ only replaces the transfer-request path.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs-uclass.c | 75 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 68 insertions(+), 7 deletions(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index b922012b740..872a70d1e80 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -29,6 +29,7 @@
 #include <linux/dma-mapping.h>
 
 #include "ufs.h"
+#include "ufshcd-mcq.h"
 
 #define UFSHCD_ENABLE_INTRS	(UTP_TRANSFER_REQ_COMPL |\
 				 UTP_TASK_REQ_COMPL |\
@@ -416,13 +417,21 @@ static inline int ufshcd_get_lists_status(u32 reg)
  * ufshcd_enable_run_stop_reg - Enable run-stop registers,
  *			When run-stop registers are set to 1, it indicates the
  *			host controller that it can process the requests
+ *
+ *			Task management is independent of SDB vs. MCQ
+ *			selection (MCQ only replaces the transfer-request
+ *			path), so its run-stop bit is always set. The
+ *			transfer-request run-stop bit only applies to the
+ *			legacy SDB path - in MCQ mode the queue itself was
+ *			already enabled by ufshcd_mcq_make_operational().
  */
 static void ufshcd_enable_run_stop_reg(struct ufs_hba *hba)
 {
 	ufshcd_writel(hba, UTP_TASK_REQ_LIST_RUN_STOP_BIT,
 		      REG_UTP_TASK_REQ_LIST_RUN_STOP);
-	ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
-		      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
+	if (!hba->mcq_enabled)
+		ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
+			      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
 }
 
 /**
@@ -466,16 +475,30 @@ static int ufshcd_make_hba_operational(struct ufs_hba *hba)
 	/* Disable interrupt aggregation */
 	ufshcd_disable_intr_aggr(hba);
 
-	/* Configure UTRL and UTMRL base address registers */
-	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
-		      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
-	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
-		      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
+	/*
+	 * Configure UTMRL base address register. Task management is
+	 * independent of SDB vs. MCQ selection, so this is always needed.
+	 */
 	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
 		      REG_UTP_TASK_REQ_LIST_BASE_L);
 	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
 		      REG_UTP_TASK_REQ_LIST_BASE_H);
 
+	if (hba->mcq_enabled) {
+		err = ufshcd_mcq_make_operational(hba);
+		if (err)
+			goto out;
+	} else {
+		dma_addr_t utrdl_dma_addr =
+			dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl));
+
+		/* Configure UTRL base address register */
+		ufshcd_writel(hba, lower_32_bits(utrdl_dma_addr),
+			      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
+		ufshcd_writel(hba, upper_32_bits(utrdl_dma_addr),
+			      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
+	}
+
 	/*
 	 * Make sure base address and interrupt setup are updated before
 	 * enabling the run/stop registers below.
@@ -709,6 +732,9 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
 		return -ENOMEM;
 	}
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_alloc(hba);
+
 	return 0;
 }
 
@@ -915,6 +941,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
 	u32 intr_status;
 	u32 enabled_intr_status;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_send_command(hba);
+
 	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
 
 	/* Make sure doorbell reg is updated before reading interrupt status */
@@ -964,6 +993,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
 {
 	struct utp_transfer_req_desc *req_desc = hba->utrdl;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_get_tr_ocs(hba);
+
 	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
 
 	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
@@ -2201,6 +2233,33 @@ static int ufs_start(struct ufs_hba *hba)
 	return 0;
 }
 
+/**
+ * ufshcd_mcq_init - Select MCQ or SDB for transfer requests
+ *
+ * As in Linux, MCQ is used whenever the controller advertises it and
+ * the vendor hook can locate the MCQ register banks (for example from
+ * the devicetree "mcq" reg region); otherwise fall back to SDB.
+ */
+static void ufshcd_mcq_init(struct ufs_hba *hba)
+{
+	int err;
+
+	if (!ufshcd_mcq_capable(hba)) {
+		dev_dbg(hba->dev, "MCQ not supported, using SDB\n");
+		return;
+	}
+
+	err = ufshcd_vops_mcq_config_resource(hba);
+	if (err) {
+		dev_dbg(hba->dev, "MCQ resources unavailable: %d, using SDB\n",
+			err);
+		return;
+	}
+
+	hba->mcq_enabled = true;
+	dev_dbg(hba->dev, "using MCQ\n");
+}
+
 int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 {
 	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
@@ -2243,6 +2302,8 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
 		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
 
+	ufshcd_mcq_init(hba);
+
 	/* Get UFS version supported by the controller */
 	hba->version = ufshcd_get_ufs_version(hba);
 	if (hba->version != UFSHCI_VERSION_10 &&

-- 
2.53.0

