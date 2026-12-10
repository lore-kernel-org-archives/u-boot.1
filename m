Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374DA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iUqm3yLC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ghIcILdO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO+8W/Sd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4199F60B44;
	Thu, 10 Dec 2026 16:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ScaBMQK2fQIz; Thu, 10 Dec 2026 16:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4E2560B1B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921600;
	b=gF0YM6T052adDV1f8XnFT/KWteUY8JBTQs24FDUiN/FhMgmXWdHsjyUIP4h9BVqHd77K
	 gSf2RQ6dE0AmmJbeo469ShjYHz2O22woZZU3H921qofNWNEjb56ajGWnD8E4ZQsY+pqHl
	 I4tSdTflDvI9/zQZPfh/ibhiOwHLOVz31PX9AADfSi/ujg65/LxrrddkXSSPc00HBZbnG
	 ZKuadW1TvnoyGignFry6BLA40bH92DulzGzi/G+VnGWST2fhOLKwmxQAzf7Qlb0J9ibtR
	 8Vi6xY7aTcC6K11u1jh9AYESBNDxhPlqRLyMaQ46mqKMwTH/xgStxoMfa0RTB99pzYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0KMlqh4az+6pMUrOCRbfCtXP79/cdRvZUjmU3Kcp8tc=;
	b=Ef4ffhJ/RWgIIlVRxm0eUQmhHQm/98J4jWYxA0mSe3Z1zMQMCIw06X0PbCdZOyohV6fb
	 eaxuOIqNe4cFwEpy7MvIVwOLWLdJ7j6BSitct06vobkbOldoHz622LjgFPONn9usXQkAR
	 dUNmbdCn0AEdzeE18lgOy8s8Csi5hxwaAZ25TgeXvjn7XwwhRfwk8RvDLU2M9wdaukiHq
	 y9Sgx27yJnJ5TPCTx4sNH42+sNa7d5J51RHj1t5m4F9vjsYbNkid5eIFhzMTxcLHFLo/d
	 XaZtlzaGhW+GegmKD9gR055do9ESCXNAxx/7joCziA6Gm+/WrX0W/HpcaEuF40R7Paw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ghIcILdO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gO+8W/Sd";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921600;
	bh=0KMlqh4az+6pMUrOCRbfCtXP79/cdRvZUjmU3Kcp8tc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iUqm3yLCglxM9bs50ps4B/uqTnOibJDAwPUn2J5T1gfYtyZOotXnDfHnnJHhqwcq9
	 7ZSgvJxr/2hcnATFfq97KvhBPDaqDha7C/i8u7aibVArFkkWBjYkxiD6z6a8dA4ZyU
	 CS1tGbz1RxtCqJCAq0qwZ+SROHdsMd4xyGENjZyAE39Y4XcgSXE9swrouekK0meK/g
	 a2L1J3SFr2s3PkGL5+Ie8JuERRjyrCwbYhkWT8l1nAX5i8mtoS37c42LtBxCEwmUlZ
	 /3cKzpcipnwBrq92s1MxfXBsbkb3Knn5JZq6ZQIdkR5dfFAsv1WXhtMQJnqhtxI5Mt
	 Q1jOYnoQzTwCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4E2560B1B;
	Thu, 10 Dec 2026 16:53:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B70CC426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9D073606A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TSnx-YYXCRfv for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:42:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52EAB60684
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ghIcILdO; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gO+8W/Sd
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 52EAB60684
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:35 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAD1vEF097817
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0KMlqh4az+6pMUrOCRbfCtXP79/cdRvZUjmU3Kcp8tc=; b=ghIcILdOpj6ge14T
 6MQPFSXADq4NdVw/r/dsa45r05V9U7vhLVuDIouxAK0FAhObrncN4aR/yZUKXxrp
 Aff0I4Pn5OtvZmuFpvd9HE9/gcXrFxGHZMlZnmA1GY/JpBS28JpCfTepfEnQE0qP
 Mi2Sk7bTW8KvK/fFR0AzpHx9kdI+jv6ETpm/jouEfWHQMsAeHoGsLvUfPdMbnJGD
 fgKYM9N/g5e7AnoibjCJzJaive9u4f0UrtJIqMBTAI4uJTitAAUIFYLNlb8iSh4T
 Q52wusqkcmHpKIxVOXEABYTpi3gDnHjzpKASOns8yyYhYwyxQ884t6XZyqXj0nT/
 ffVCsg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghnhm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-339628f2bbaso330967eec.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913753; x=1797518553;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0KMlqh4az+6pMUrOCRbfCtXP79/cdRvZUjmU3Kcp8tc=;
 b=gO+8W/SdEqHOEmt13pawPoUV3hb2MO9TCZdJCbHgtTPJnOS6bDsAjiHkeP5AM+jBAt
 YWl2tP2Ov+geYkfiYbEIvuaZQ0zeQ//6jBsowV8fNilUuN3EF44oiFZyFFWY7c8xRsJ6
 LxMsDxplrCKRc5d5hRRGZWoosg4OsZ4MBlHsysQ1AZDf2KZozXEifMXeQ/Z/kvNxSZFT
 d51RSvY4BiCI3ohzx0fWjQIlsJaMABksCKxJ6/RJBIgvQzwD7CYw5gf9BF0CR4myG9VX
 mKjlSmjTeIv/98okKu/h3BkmtAVsnAJ4EuWzjui2WwEIYgVbpD1bl4s9oLtx1comBlOe
 7e6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913753; x=1797518553;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0KMlqh4az+6pMUrOCRbfCtXP79/cdRvZUjmU3Kcp8tc=;
 b=XtEdzRHq/ZuMda58BDPFJQ6M7NUmtMg4YuNMZTyaRNVnM18eZYuLEsOT9PKD3tngWE
 uLI+yJQEk2PnK04R1AYIF8CVh1AirYMi+l8jYxTiCKqm42usnq+VFTe8tbP0ESqnHp70
 49vVnn55zMUMKhOepXCcV7M19OmZZn69bPTj8XviFyndOeV6lbR0IKwN5zMXDaceXnnq
 YYHgrLRo7TBrZmI/3Z0shO8L1CNjqRNnJmtxa2dEfDaBfCLP6lhIRdXG2cmdEDHGcKTX
 2BuZ7PgSd6K2Kkc4i+qWxiawrK44/uZN61lLX0MlVH5eWFLdApa3V6YiW3CTVE3qNUSP
 OH0A==
X-Gm-Message-State: AB4q+uEH3RaGsw5HFmxxxsEO7K2qKioJf/xnYN+nvwQLoILZIY0WstH+
 Ov3ozOXiR6kayf/NQBlmOGNwpVVjiXyAR2Kt4I63BsSmThVl9zjE0PkdrvbKm16L8WSg9lKs7tU
 a0TGc62LUV150NgLJ50yLnx1Lx1RH64J6A9NoSEA0papjj1oaXkHNZY5sdf22htM4yziKtsY=
X-Gm-Gg: AZFdTZcNJQDQN0sViv660enPZ2eURF4oDJVFTe8P3ewT3cvFMtGN6N6gsPWYxg3So93
 e+UDkf1yOKA51sx55JvvMI3x/iPf58ZJuE2S++NW6WDDP/YQV6XIujJM+qspJuGPxwDEGkdOmJh
 QuSRo4CmMi6cgKnUT1t1HC5BVL9BvbxaSM1M8GxSlm4vR12yGWnzCJJoDXTyojyf0BIV56Ykyqk
 F/rJRV3D/9i35EDPrql2ksm0RI0scKdFGlw7aqhueIciEQ4QDWUICmJburEy+GDTQbtMkl0SXXJ
 8xfMnqNGbYGhN8RRqvuyMmCfsqyuIvPO0JtH6zKaYXYrXVIbzfaCzhYC94VeVUbBfEnPYJp4NmO
 HT0mBTYthVFyydToiORh6t11u3xaRDx/jx7rWxSme0sBP9smxQ0kd3oj0fwwwOkbNGBkuk6JJB6
 xt/ltGt1lkrCM=
X-Received: by 2002:a05:693c:42c9:b0:386:c9b4:86e9 with SMTP id
 5a478bee46e88-389c3a6fa81mr6416273eec.2.1796913752698; 
 Thu, 10 Dec 2026 06:42:32 -0800 (PST)
X-Received: by 2002:a05:693c:42c9:b0:386:c9b4:86e9 with SMTP id
 5a478bee46e88-389c3a6fa81mr6416221eec.2.1796913751991; 
 Thu, 10 Dec 2026 06:42:31 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.76])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc8e83sm17714876eec.26.2026.12.10.06.42.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:42:31 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:13 +0000
Subject: [PATCH v4 2/5] ufs: core: add MCQ state to struct ufs_hba and
 vendor hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ufs-mcq-v4-2-65b56cb79cf3@oss.qualcomm.com>
References: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
In-Reply-To: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: hB3zWHud9j0sIxLudZdEyYH5B6-SO4RP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX0WQFC9QOLc31
 a3zYHZtx5Oq6hdhm5UeO0H0+OUu3f1on9SARTWprczICC+SFHBmBTM67TIj9uEaYIxHE+/fafyV
 tqL4SJdZUOpFvE3nxa+SO5o31s3VMD3P6rY90XxV31tppo8YFaShboDP4FkEvQ9IwjGPk+fk6+r
 2RC7obMrDr9HfUP6bfxunPg4qejxDm+Lmrdz1qXNcYt38modeE4Xc7qv+le+P6L388fVtXVZmV0
 oQ/pcw1i0ZjWBAL1BBdVxJdn0nPSD+jGpUfgVcqkSraTMWq/elYYS+HL0zeqhIfthvFPbQj0esi
 y0NBWI01adq4dw6ha7bnqZA7tSbzFWu73e3hZ0x6ra2d0MNiuu0I87OZd0ZAcoDRZFZc2Ni00Gb
 c41LWnZCg8Trptym5ZhruVcBReKqCYhxqJ9Uh8J+1YDWFrN7yjCetgLAhCPV1vfL9v1upThOEzo
 adCiPmqC1ZyfO3UUCpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX+LzyveihwUr+
 NYQ4cwOJkAMfS920V5wRXKcDwbOe8FbZGXcaS/U62VVJQhHJta3Sc7GqaVSV05BY3t8UkkglRkO
 kPOsjk97JN3mS6qoCND+4V6VgI+volY=
X-Proofpoint-GUID: hB3zWHud9j0sIxLudZdEyYH5B6-SO4RP
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aba59 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouec130AJoygNlaUURN6KQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=zQHksGAAksIZUFrcOMwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:53:15 +0000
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

Add the mcq_enabled flag, the per-queue config/doorbell/interrupt-
status register bank pointers, the SQ/CQ ring pointers, the
head/tail slot tracking and the mcq_failed flag needed to run
UFSHCI 4.0 MCQ, together with the struct cq_entry Completion Queue
Entry layout that the CQ ring pointer refers to. Also add a new
hba_ops.mcq_config_resource vendor hook (and its
ufshcd_vops_mcq_config_resource() wrapper) that a controller driver
implements to locate those register banks, since their placement is
left implementation-defined by the UFSHCI spec.

The hook is called at probe time. A controller that advertises
MASK_MCQ_SUPPORT but has no vendor glue for this hook, or whose hook
fails, never gets hba->mcq_enabled set and falls back to the
existing SDB path.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs.h    | 37 +++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshci.h | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 9f55735602b..8f95b88ccdf 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -531,6 +531,15 @@ struct ufs_hba_ops {
 				   enum ufs_notify_change_status);
 	int (*phy_initialization)(struct ufs_hba *hba);
 	int (*device_reset)(struct ufs_hba *hba);
+	/*
+	 * Locate the MCQ Operation/Runtime register banks, which the
+	 * UFSHCI spec leaves implementation-defined. Called at probe
+	 * time, before memory allocation. Required for hba->mcq_enabled
+	 * to ever be set: a controller that advertises MASK_MCQ_SUPPORT
+	 * but has no vendor glue implementing this, or whose hook returns
+	 * an error, falls back to SDB.
+	 */
+	int (*mcq_config_resource)(struct ufs_hba *hba);
 };
 
 enum ufshcd_quirks {
@@ -722,6 +731,26 @@ struct ufs_hba {
 	struct ufs_pwr_mode_info max_pwr_info;
 
 	struct ufs_dev_cmd dev_cmd;
+
+	/*
+	 * MCQ (Multi-Circular Queue) support. Only ever used for queue
+	 * index 0 - this driver has at most one command outstanding at a
+	 * time, so a single small SQ/CQ ring is all that's needed.
+	 */
+	bool mcq_enabled;
+	void __iomem *mcq_cfg_base;	/* queue-0 SQ/CQ config bank */
+	void __iomem *mcq_sqd_base;	/* SQ doorbell/runtime registers */
+	void __iomem *mcq_sqis_base;	/* SQ interrupt-status registers */
+	void __iomem *mcq_cqd_base;	/* CQ doorbell/runtime registers */
+	void __iomem *mcq_cqis_base;	/* CQ interrupt-status registers */
+	struct utp_transfer_req_desc *mcq_sqe_base;
+	struct cq_entry *mcq_cqe_base;
+	u32 mcq_depth;
+	u32 mcq_sq_tail_slot;
+	u32 mcq_cq_head_slot;
+	u8 mcq_last_ocs;
+	/* Set after a timeout or fatal error; the queue is no longer used */
+	bool mcq_failed;
 };
 
 static inline int ufshcd_ops_init(struct ufs_hba *hba)
@@ -775,6 +804,14 @@ static inline int ufshcd_vops_device_reset(struct ufs_hba *hba)
 	return 0;
 }
 
+static inline int ufshcd_vops_mcq_config_resource(struct ufs_hba *hba)
+{
+	if (hba->ops && hba->ops->mcq_config_resource)
+		return hba->ops->mcq_config_resource(hba);
+
+	return -EOPNOTSUPP;
+}
+
 /* Interrupt disable masks */
 enum {
 	/* Interrupt disable mask for UFSHCI v1.0 */
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index 90cbf87a3a4..e06911f292f 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -445,6 +445,42 @@ struct utp_upiu_header {
 	__be32 dword_2;
 };
 
+/**
+ * struct cq_entry - MCQ Completion Queue Entry
+ * @command_desc_base_addr: UCD base address DW 0-1
+ * @response_upiu_length: response UPIU length DW-2
+ * @response_upiu_offset: response UPIU offset DW-2
+ * @prd_table_length: Physical region descriptor length DW-3
+ * @prd_table_offset: Physical region descriptor offset DW-3
+ * @overall_status: Overall Command Status DW-4
+ */
+struct cq_entry {
+	/* DW 0-1 */
+	__le64 command_desc_base_addr;
+
+	/* DW 2 */
+	__le16  response_upiu_length;
+	__le16  response_upiu_offset;
+
+	/* DW 3 */
+	__le16  prd_table_length;
+	__le16  prd_table_offset;
+
+	/* DW 4 */
+	u8 overall_status;
+	u8 extended_error_code;
+	__le16 reserved_1;
+
+	/* DW 5 */
+	u8 task_tag;
+	u8 lun;
+	u8 iid_ext_iid;
+	u8 reserved_2;
+
+	/* DW 6-7 */
+	__le32 reserved_3[2];
+};
+
 /*
  * UTMRD structure.
  */

-- 
2.53.0

