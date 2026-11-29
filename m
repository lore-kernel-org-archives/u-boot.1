Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB5D606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DUB85Drf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CAocnJ6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUPWnE91
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EFC36064C;
	Mon, 30 Nov 2026 07:17:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7U1c4pg7iRjQ; Mon, 30 Nov 2026 07:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BFB7E60690
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023078;
	b=OzqP8n0FMdyF3zbg+nn/LFRb+W4tHuvOhRhRWgIYA9cM4mL5LVKZF9wSuEeUl4wIXR4E
	 d4U1d5O6YEQv6QpGSPSoq7qNaduu49gyLzGyZMHGpQKfTPAxXQelEmi+ysF//uF/5LbwH
	 hprEGlrH0/rkV2vavSvmGYqHdK99qEAAeKdoIqd5gZbEjzqDbwQGFw57hp0PI/R9uLmJ7
	 Wiyuf0iwP5fY3/pxlHURWqnmzJBu0IT8xvsxk9Fs5ktB4PAMhHZuplV4V43vGeulyrshO
	 prYt2w0m8DU5Qv8M7oITg9CIvZQccxl3sOkVOhVP1TDoe/Wvbz9Ff5vFGT19994uXwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023078;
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
	bh=1OzMp7xaozQoj5rGwKbN5qNNKcrkLZFPuVjiGglHa50=;
	b=ATfhCQzB7unHFk7P6sHy9J4Pn1f8ZfD2dMC9KipOwej/VN6X0g0vrMCnYK3fQtRPkP4I
	 pnHg11mftJJYivL44XTpWqhouLPcypnOTMYT4DjZn4VfSrMSN+i9K8C0R72AOwuD+XGU8
	 F5daYUvQndSFsvF5mtzwFPa4XT2g14It7tDoXvJPG7QJrKKpwrGyiIjQviJYayz4bph3S
	 FaPCww9xoXErt5lx8qZdDy3wXqFWvUanBk4TdGEe+YuMPsMshFCExSKSBvEIk+Xc1IUP4
	 RuyZ1lpfAgXtli1y3mCjVPjjciOBRobQ0mQE8CU0tEk0INfqIJYd2miugxq2SnUinxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CAocnJ6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUPWnE91;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023077;
	bh=1OzMp7xaozQoj5rGwKbN5qNNKcrkLZFPuVjiGglHa50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DUB85Drf8szlHh0A2E83FyaNXwRZRCqxGhGH1XvU0umSDPju2FusOXSeJb26deRhW
	 G46ErIdDUr8NaqMyuFq0gHKpYYQHvnx7k7oL9BYwXfhCRxwpPmIz9VoBfahGfLo5PM
	 6V8iahOJJ+gKNSjm7NhmhwKpavWDPaKBdk7trTBw9cfDdDCkcWXdYQcJPFsccYOilW
	 qdMv31gzR9pshTBKSkpxmgvTiyX7ja0rwq0c3Bp0j9ma2JpgWg8HFHFFBBRtd7xbLw
	 BUyZ6fvQKaVTgQ9XAEWS6c7CrmF0apCHhUGGoLCeQXiNB622CgOOZRPKfbgm2lt/Ar
	 yZxHsF93lTyEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFB7E60690;
	Mon, 30 Nov 2026 07:17:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 14F5C49D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0681F6060C
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MRG-Vm7TD8Z8 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 09:09:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C04B060607
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=CAocnJ6g; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=VUPWnE91
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C04B060607
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:26 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT4IXCH3797614
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1OzMp7xaozQoj5rGwKbN5qNNKcrkLZFPuVjiGglHa50=; b=CAocnJ6gr7hmTkT2
 RaszfFF14/UUrNd/0PdQ9B5RsvS1QY2IBeGKIvq5TEn/GGgllNcPwjtyU/8GFiEC
 sMrTueygC8/EdXKsYGD0H36kkiqKTF8Kp2JT5sWia3h0Rxl805LiGr7hr7FyrExk
 XchINFzoyDOm6WtV9yo5IGzaiNHd5x03fIkrthonNiI6lqLIfAJybs70+v/cAj8S
 L+r1Ok1QZlQonxrYFPtZ/vQ/CvadXVfl1FXttaxHivAbwsMuR0ck/bS71PVujXQ3
 3EUXdQph0Cav5UB+CqTHi4m8KmLiw4st23Qvm03dm9c87n6NLIUKDkASb6X/OlBh
 Tkgn+A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnejw9k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:25 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b23f91cd47so217064c88.2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795943365; x=1796548165;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1OzMp7xaozQoj5rGwKbN5qNNKcrkLZFPuVjiGglHa50=;
 b=VUPWnE91dLHbj8ku7iuDaszczoeOff+/rXPyoPmAByOyVq+qGdwNHm1NZRXBNrojFo
 CsyjRhYdSnygwo6/HrTH1LmpYPXU6H81bqLAOzOEoBVd4YJpe218VhHhhrPKaBK6MoW2
 gO62KE4sKdlnXY4/3Aj3SaQYNgMxbdrQb70ZSrRewG8nMTLia66A4a0A6Yu1tkjKGdjc
 qQ0ZDRut36X8V1I1HVgMdsjnmhV3lCK0LUkZFRA+mUKkUQhwnwmHWvQXXCD3/AZsWzzx
 9oTMl2NefrPcq6AQMGgBF0qptv3iuPwANMkWYJBt3LZOuYSZZ/X9xr7O7jCSV/Q4Hx7y
 lpvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943365; x=1796548165;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1OzMp7xaozQoj5rGwKbN5qNNKcrkLZFPuVjiGglHa50=;
 b=PL+5nbJNT6CYQofyPgXGGPXW5ktEvqWquOj+B04ZAIGm22mvHjDZMPxqXmhoSlKPfg
 UwH4grNtS4hDOPaXEap5Kh7uymPiUsCLO5xylQaP5WHMmhRuZDmDayLYBm9CyliMrsG9
 hpyg9DJgu479H93klRQT3DLBxj3fUrlidd2AuzGYCrJ6bWj2T++qd40P9Rz4HJ7wiJW8
 zpcnYyn+aRnBJCbdIp6CJ6RAfFqZyXLu/vJ3LxCmulxw4MplmON3nCgxkYXgK1jdB6bH
 WB6AIZYLO69A/S0xPl9CiEbKz2Tx/j/jVxQI6XlUrMiwY+KylkHLs9iOpvUN040HZmLm
 vFEg==
X-Gm-Message-State: APuU4Z/Yzdmv86WgGyLnJnR6DN149IN6MRYIWZrAAyTeTD1aT768c8uk
 HxN24/b/hVECvul6sf7gvcF0Xk8Dm+p3QVoN+GUXS/GimKXJ+dvW52uZOHcrSsr4wp/jbfp3ODB
 /pWbaIpc/ZtHvpQsmonB7VlPVEEGrjI8gg49fd/+ebe6dPHl/o9Uptl8G/B1BCDXR/Kv/aQc=
X-Gm-Gg: AZFdTZeUc3Iz71CALV+zD9g0PLy+9TMmRyd5SNCfIacKnQMG1WR6vKtdajMbi42ffFx
 j13zs4yRHl6j6Gj0lyxkICRz36jD9xIuLoEC0yM+fGw0ByQY+pUnPICbW/Qb2wWZFhHegMxVd1k
 +Xz/ayK+sSwbs7hWNK6v+5bsWq9jZwhp4hm6i1ZaFXFnTScCkA/6t1PFaD26LZIIqbK1B2bJIhB
 cpgtzZDQ3iBAMdxeNm44K3sgX7kQ2o+QMyEWlMt0RYVvAxXRglvCgtG9Y7alpanRQetQ+ArLnI+
 PVa4M+glawf6tzxTAluB9zmF5t7rDUtE+Um1CtiE14sa7mdh9K4Dsd9n3FOxsHPMfm0iWQa0eiv
 cW4b97AVOT/yvzViSI6fPqh/PNZV5ejrNSq4apy6dEc3EKr6cpm5k9jBHzBWvYJqLdUX0fxlOWS
 eShLqUF16+kL0=
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id
 a92af1059eb24-1b5568a8a08mr40137316c88.1.1795943365073; 
 Sun, 29 Nov 2026 01:09:25 -0800 (PST)
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id
 a92af1059eb24-1b5568a8a08mr40137271c88.1.1795943364544; 
 Sun, 29 Nov 2026 01:09:24 -0800 (PST)
Received: from hu-bhaskarv-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm67356910c88.15.2026.11.29.01.09.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:09:24 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 14:39:03 +0530
Subject: [PATCH 1/4] ufs: core: add MCQ state to struct ufs_hba and vendor hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ufs-mcq-v1-1-1a9552f4993e@oss.qualcomm.com>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
In-Reply-To: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: J7rr9TDzII892poh-2Vbwr1bX8tFplfU
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0bebc5 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uc-v7EvHivRvps0GJzMA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX/7pbmTtVoC5P
 u+WU2wtsReOd3yZ2vDGJriFGT+rQrxuSAQ5ozomI3MftQZwajyLK6LZ9m+NPlf45CWEia+SUlmI
 OzH8/VLTK0sVFPIRtu8Efh3eSrwhhW6SP9hQrw1yzuHGWF6josckFsQ0wSRrriudyFDzLxf0RGe
 05MTHDZWCqzsWb0HKZpKfFdAIrNmnvXowezV3WsPpbV1TYJAn2oK8+HeSbELtv9UfRFk1c3eMLH
 Sb2p9VOLAhpwz+fNbU7ahUgjb9dkzblVdwLrjNfgJQFPyramcsZaxN8e/YQNeCMEL+sae8RktYZ
 l5xLByXnyQVsQM2EibM/6zTSYgL0rIAwDfQoFXojix3AKOqRcLMyyS2Z12jeq6iK3bnLUi6SJSZ
 QMXIQ2eIyAZyYMe1DOZ4rQBo6dejXXRccc375mhYxUjTcSyFTCGV288xNESLcTPTb73BQcQzIb0
 HYo8+kyDUPpyPw0vWog==
X-Proofpoint-GUID: J7rr9TDzII892poh-2Vbwr1bX8tFplfU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX2hbsu6oaDVsE
 TTq+u0b/0OyUplizynLuEFeiXwTLOkD3uc0sF36MFr/C1v74dKe+Fpui4gBazJ0X4hhV4ZAN3B6
 bv2OKyU/QhXjo/A76Z+OahjCTwFNiFU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290036
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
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
status register bank pointers, the SQ/CQ ring pointers, and the
head/tail slot tracking needed to run UFSHCI 4.0 MCQ. Also add a new
hba_ops.mcq_config_resource vendor hook (and its
ufshcd_vops_mcq_config_resource() wrapper) that a controller driver
implements to locate those register banks, since their placement is
left implementation-defined by the UFSHCI spec. A controller that
advertises MASK_MCQ_SUPPORT but has no vendor glue for this hook
simply never gets hba->mcq_enabled set, and falls back to the
existing SDB path.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs.h | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 9f55735602b..dca12b9cdf7 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -531,6 +531,14 @@ struct ufs_hba_ops {
 				   enum ufs_notify_change_status);
 	int (*phy_initialization)(struct ufs_hba *hba);
 	int (*device_reset)(struct ufs_hba *hba);
+	/*
+	 * Locate the MCQ Operation/Runtime register banks, which the
+	 * UFSHCI spec leaves implementation-defined. Required for
+	 * hba->mcq_enabled to ever be set - a controller that advertises
+	 * MASK_MCQ_SUPPORT but has no vendor glue implementing this falls
+	 * back to SDB.
+	 */
+	int (*mcq_config_resource)(struct ufs_hba *hba);
 };
 
 enum ufshcd_quirks {
@@ -722,6 +730,24 @@ struct ufs_hba {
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
 };
 
 static inline int ufshcd_ops_init(struct ufs_hba *hba)
@@ -775,6 +801,14 @@ static inline int ufshcd_vops_device_reset(struct ufs_hba *hba)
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
2.34.1

