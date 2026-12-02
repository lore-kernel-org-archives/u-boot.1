Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B9B606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jd6Xic+V;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXIfZkFc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F/bwEk5I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D068F403C7;
	Wed,  2 Dec 2026 13:30:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vb4_hJ6uTLug; Wed,  2 Dec 2026 13:30:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 183924053E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218219;
	b=Py5Bo8zt81gbo/2/jJSLvJ0S0qp4n/L+DK5opzfYr4EOCp0SRJ7TIpxKGKn3dRh5VEKF
	 QYMwA6K/EcJIlwAjzDE3tfIjuotLZHAk8Vfq/5prS8WELqZcnMimUfzeU2wh4lzXZvGu9
	 OlyP1R0+XHwkW8iVc0L++cZjHT+R8V5tWcAT09bJV/5q1FnawKwHLU5hoewDejWZDkTMm
	 xkNZobyG/dFkSIcp9LVXHgmIgGb57nIqbEcvpdwB+gj8k+wJkJk8bdjR3HQ+HhERoxBYY
	 o7z2bPHqVvhZsHdCjxtNQbyg9pysb7/m/j1qlKdXLIlDZRsukpXdC4SPwonBCahhbXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EpMT5PWabTOAatQLbglaBp2gB7djSrkYnSh5ZdAJ5vU=;
	b=Eflizj3qpxejwSL1xFfeRCjPdyUTJg5jFU9OEcH9PZMBH90Ynmrz4a/20RX9H2KZHOfb
	 drn3EfayKpilapQxK2zLiZNvoUPUiEU6MyV3zN0NBwD/8hP16qUXSuGcDi3IyIY26KB5P
	 lbbwyphIRtEf1zdwmiQB91RuMiNC7/e7MZbjSJNSQZnuS/HRtTZIWhlmNXTwxShceGvLc
	 4MIhGzzZXmZP5Kt29vI01TQklzpz6rqu4ephmwK9LMGuDvkd/fw4BWOKT8mxYGu0aQHGW
	 TVpirWFCmve4pmN3QB10HbFxmCnea5T7NPImI/B2oMYnOTsG4VFRpkKQtrmwN/K3GUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXIfZkFc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="F/bwEk5I";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218219;
	bh=EpMT5PWabTOAatQLbglaBp2gB7djSrkYnSh5ZdAJ5vU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jd6Xic+VU4wpKSI6mdKNKhFHFoAXYS+AWrvCedUyeMllSOsSMXEyTYDPrDxz35uZa
	 3hTvZiutgSx89Z54MWIa4cRnjA4i/4DSYsZLyqRD8o2BNgTFtq/EdpoZmF92zVjtYc
	 O7fIOeCI+NQgVOXw79nZBLVxJ00PF1+RjOxqWkvItcqsRkE579BnfRAhKyqAL+k10r
	 9ySwDXWVYCTWVuOVWNhacPGD5+B3j2UIaM/f3t/4pmudSG1D+W5Ec5nby6T5FSJtKS
	 2/yLNmXrQaw9dmc5MRldJ2QUSnkpX2wgVvrO1dDBG0Kepxhcq7YgASRoEeQOTbJmUb
	 Z4xgLsFJNEJ4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 183924053E;
	Wed,  2 Dec 2026 13:30:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 978F22FF
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D8A9408A3
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t-luL72Xurql for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 05:31:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7051F40486
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXIfZkFc; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=F/bwEk5I
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7051F40486
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:06 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uI7v3302412
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 05:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EpMT5PWabTOAatQLbglaBp2gB7djSrkYnSh5ZdAJ5vU=; b=IXIfZkFc4iR3T35R
 v34epziF3QKyoZBDF/hqnXXcCcbxqkfkutWf5YPn25o3iWhQ8FcTz0VJQF4MPgE3
 pmeAhTsL2r0Matv9mhLlh81hjCkIKHToNiGzBFhzeuN82jpLlJsJhC9hNa6gryNP
 hmIrpWiDisFZLgy4Z7eD+qDnE8WPtfhd5GjxVaEltfWoaX3oESYYaRV9mMIO7ul7
 pnLfxEEz3H+Dgaa6MKJ44ytY6zwF/VoYlu/upE1oXOQXEIW7BvdCkwOgxHGsYE+2
 KbKN6OpEoK/nTULLRoWCi7F5U6CRsRrT5wV30R7Fswmkxmo7Raa7GwvG4oeMuwSr
 HNOnYg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hu9k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:31:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30c58d35c0aso1758391eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 21:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796189465; x=1796794265;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EpMT5PWabTOAatQLbglaBp2gB7djSrkYnSh5ZdAJ5vU=;
 b=F/bwEk5I78bAZPoCGbwqlKDlFb2YYKK07/Ti9la7Tc3Dz6qLkJ36AxoVPv2U5Movhz
 tZ+VYyatkDDvO/s0xMNEmfsFdBLMYB2EAglT1WqaTOyUKRrCipHvx8ZkAQMaWY7QXP54
 1Z1479Bb8IMk80NDoF81fVIAz7kX67hRNRJToAFH15SiDrJYStCYtAINMKUyegJ0pjsF
 dvCtCnEWwfZ5Mej8RGKip1cvLhGCqlbotRJXJV1/Sm7/qA9LCRoFsAuPlG0Ni96OjhyV
 oxINCzS80g1namXkk184KVFQSMDpaS4EdZhAGEcIOlBdxrezc4Ci8hmyTSp3PxNj9VuF
 nRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189465; x=1796794265;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EpMT5PWabTOAatQLbglaBp2gB7djSrkYnSh5ZdAJ5vU=;
 b=bJkOlnNTr++NlscVr3R/f2gBjb8bC1Llgcv3+9Cj+3UrUOMfQyR1+kb3nmSIdmM3+K
 /Sjs0b+4xW7OTdqvB07dr9cIwsO29vHDNzX6bO51bT+G56tOYEbZ0yT9iqPPZpMKrzQm
 RQmNI/+JngSVWqV9ZWj8mliTEIFxk+aPZt5TOsvkPlVQgBdx5BiecEhv9AAzdFosVpZH
 As8E7LI0C3bWhh2EiOC/rmTUqSs1tSGAKi8JvtEPjZmA6YBrch1l36dEtumUOqUxaVUG
 hZe3I+BZvncy7qVKdpvRKujCLXqMFBdRHcZa0ARmiVOHLQFRBpXQvEZCGGsku2NquEN0
 HIxg==
X-Gm-Message-State: APuU4Z9q34g9yNmLalY0Qpc9rkpd3ClM4wHVCJQiauS+VbFL7QWhGAuV
 ouakaHZ0IHXfRyhevm7pjCfQP+PL7YfWgYM7lehb2xNhcVXzcCE4+DHpw4CN+sk7t0/M2s461hS
 TR8zL9uz1BxYMvr4YgMXSgOFuxJmUJZbKkApWADWt3d8ewUjg3I/Amn/VLqDjjIC38Dki1m4=
X-Gm-Gg: AZFdTZf4sGdU17M2iwvyDHPGderFFlM9VuMfkbczoQhZlP4bLnfs1Q1My05mjcEe6aK
 fX2UkkebO4wA21lFlXD0NaS60q+DpqFjANRAAC5ws3J64zMSvIucLMXy3X0bMT/1bBzmDGoXOBH
 jL68P8VD1GkfOHSP+0JI6/nflTp77/8mOD/FJPXG42moopTdN4Ig5e63NqLQMXwIYA3EgyKvQfF
 1hQj6HYpsZNJDJpdye1zUnIagRVw0prMcSuO3zIgwNEDqm9lds0ECBwRpmfLnYe5Tqy6B9b42VX
 yky1UCn5NJS1hiU+/8xqKNq9aMnzdPqPQyNKc6/22FC6x2iYOvJmso46ezor0tz42Pf3VpQ7pub
 enoiDvvtr2y0JG9PCby8ZbYo+GdtkJG+8a/zlPRz6Dbu7PIu/jLTEr/WyFSW42wZ/Y7FHt4Ra0B
 hn37u+W4ZAjUo=
X-Received: by 2002:a05:693c:26cb:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-3856e748babmr59074562eec.2.1796189464681; 
 Tue, 01 Dec 2026 21:31:04 -0800 (PST)
X-Received: by 2002:a05:693c:26cb:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-3856e748babmr59074528eec.2.1796189464100; 
 Tue, 01 Dec 2026 21:31:04 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm126872261eec.26.2026.12.01.21.30.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:31:03 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 05:30:44 +0000
Subject: [PATCH v2 2/5] ufs: core: add MCQ state to struct ufs_hba and
 vendor hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v2-2-f46da4733bcb@oss.qualcomm.com>
References: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
In-Reply-To: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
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
 Federico Amedeo Izzo <federico@izzo.pro>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 6W6zykQjs7nQ2FzhmFLCXcLhLjs51pnF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX99pwayAg5Bv1
 cJUfY7U2gZC9Qi8UyY0JephDJ5JG0DB9XozcNjajtEYpAKN1jxAKtuoY5vWl3Nvbeoat3tgcqmW
 GqzYUp+ka3C6AyrhqJNw1umaclOgaJY=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fad19 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uc-v7EvHivRvps0GJzMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 6W6zykQjs7nQ2FzhmFLCXcLhLjs51pnF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX2hO7NQufD9pI
 U13S1KHbrY6YHgQNJkfN/niE1laJjxgaGpKx8uYSuHdVnB+joA24ngYBjPdbPOMM2GpljlTOLu9
 ROWeL8z5MWseooFZ3ajMbrsy//GQhIPeElAeTFlx8tkxT2rO8MSa/lsFG2rywpk3rydV+2WsMRE
 XVZoPPzuLXcVFg/Yb2FpfAYFQU086qDxHjuobrhHOQHstEGuavylzZOAdq96NqoHchPkUML74Vt
 oVdiBGYV/v4XFL0EkSbe7/WjkXOkhcMw94lbJ3xt/x4m9iz0uf5FCioQPYn5nTJqL7MilbJRchv
 qJJfS01tPu31UwNNsyci9Sx1Dh/XhpIYpE6SWopZpZx9Z+2YVfaBoTc88/hAhio8Is6PxtepUCS
 AGT9Yu8wDC5b0Shycl6ObFNUPD8RqQW3JssNkP8uCCI7NiyN1NKboKsm1bZantLDoku7UqQepyZ
 TzUPg5/jh8bRiRz0Dmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020021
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

Add the mcq_enabled flag, the per-queue config/doorbell/interrupt-
status register bank pointers, the SQ/CQ ring pointers, the
head/tail slot tracking and the mcq_failed flag needed to run
UFSHCI 4.0 MCQ. Also add a new hba_ops.mcq_config_resource vendor
hook (and its ufshcd_vops_mcq_config_resource() wrapper) that a
controller driver implements to locate those register banks, since
their placement is left implementation-defined by the UFSHCI spec.

The hook is called at probe time. A controller that advertises
MASK_MCQ_SUPPORT but has no vendor glue for this hook, or whose hook
fails, never gets hba->mcq_enabled set and falls back to the
existing SDB path.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs.h | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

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

-- 
2.53.0

