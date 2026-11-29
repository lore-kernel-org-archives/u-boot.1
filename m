Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786FC606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vd82aPZM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dzrn4flx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1P15tHY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DA7A80C88;
	Mon, 30 Nov 2026 07:18:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fb_8nkwXlzbm; Mon, 30 Nov 2026 07:18:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B44980BDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023081;
	b=Xn61snyHgTe+0MpAiqla1yg3uPUxteWmbmIRfocjgOihIhbyXtGeVh/pkV4JkFium6Vh
	 YBxgOssT0VuXip29kmSFZptRL032EGIZPUteayJP1jxZhW2zEeyY3NPVhkqLlK12BnHgc
	 rVL5qX9aI6ogYNi2//Ml9crdz0eVBBBo6KRTihTk8J+RSoH1VcMhQYSNKRZBLUbNQQ1Zp
	 hQkGYOYnfWeaMuoHz6AHG4kgB5vtwevmPpCawtSxkbY5z4oQ8KU0ZwLN4FJepneqdrLC5
	 M3Hf/is9X2H+zbZelEoKa5mM/rRtVv3QG3EQPQnHzgXFtZnmTFx37KYZemwUCI1I4yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EHYjarEacOahT7OsxjBfeogxrX4TqbVYPoNNyyKmQ+k=;
	b=YZRphGl06Dx3TLBqiZtY6rEbFWFluwFomsnW2Ecczb/s3D8nuhmaJIv/wKAWee1L0c+e
	 qLKtcWqi0lvavoOINOcgWWNQjr1dUkkTSmXB5q7IcIBoHowWh58Y3EbfgDdWE0XNqvjqb
	 RcWIwbrlMtxl90rKs+7LxxhU4ueNkC7nYm5B4cYYcbm+pCS8KBvobG4OKrD4P9CV5RVZb
	 K1rwxAt8xryX/5f02Pwk2oV8j3NDGXCbe+ejRhY1Q9XLY19Mwn9h9y6SNe/iJM0zRniUV
	 yE2xBBYuRernBZfz/1l1pbqitTHxCdi3+OHcRB4lgqI5Jkv/buJtiwTX6LkqxPrLFdw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dzrn4flx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1P15tHY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023081;
	bh=EHYjarEacOahT7OsxjBfeogxrX4TqbVYPoNNyyKmQ+k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vd82aPZMZihVSXSE5ycsVFDCnFraO/tJuUzE4kxkDa1wbtk5VLNPJ4PkjRut5kvZx
	 O3Hufldb0i/mLpelxWUkGrt17MC0CBqhxUEy/rEYAENMKLkF+Hxu8dRWkiw17sxR0j
	 1VtgE76sZkzD5gGnKJefMu1PQkueqmabBQRKIuwJAarRNZdeJd4XjMkg0vKB5nEdqA
	 PSw1eVKS1SgpIS1KpxzWzLmgjqm+kbVj2uBfssE9xrwWuIr3fehkZ/+4+oBWp5fvEu
	 A+0RLiSi4VxMRWCKZ6sfMMKNl0W44S3bxB8KYLf1ee9JAIptVOwyHRsmYGgmNqSdCI
	 1RegSa3PstW+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B44980BDD;
	Mon, 30 Nov 2026 07:18:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B663A373
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A823780C3D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6aFVPtvwpqXc for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 09:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1D9B809C2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=dzrn4flx; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=C1P15tHY
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D1D9B809C2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:38 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT4IcuD3175250
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EHYjarEacOahT7OsxjBfeogxrX4TqbVYPoNNyyKmQ+k=; b=dzrn4flxtxKqcz52
 41STWL+PSlytNPM41TSwiI6KAEekq00cfElBaziP0nkIXE25Xskp5z+2/JsRjHhP
 zVK3cCH8CMFXpuXrAV7kThGdlnZjXs4bpmav4h6fNrKl0FK41B8YiG4RBn6LWcwi
 hIetGAZXOvvGoRp3jDAAuZkPuTexFRvshNk2AN2Fv9k/y1FxAfPgB9vrY74mE+Ks
 qk2u5OgeAlwNBWd7ZovCQZVRE14T7RsowrIlJsh5foPxIY9msWvTwTdI3I5nrJaw
 3TMjDXdpuHY92yLIWBbyG0cl8w59R1ngcBDyTA/CtwG5hUBQEuELABDDDwcUvx7W
 6rdmOw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwstunc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:37 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b597143ad8so6168c88.0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795943376; x=1796548176;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EHYjarEacOahT7OsxjBfeogxrX4TqbVYPoNNyyKmQ+k=;
 b=C1P15tHY2UXVsu8pOceewJK+AJdjaQSXkFO6RJoC3SchRjyJViWijGCS/tliu32kzP
 MP1Yr1yUeREwA8+n0d84Fp9L/ve76vCgn6S1lbF0zW/MirhEV+ZV4BrBfNxD1VSD15La
 8kKRDqoaZmvTHkxj6LLLEk7Y0jxvn7nL/CLppd3qgj4/BQ22Kin5Q/2/ZU1s1FsJ2GEP
 DQMEG4PZCRIDBXRxP9+r6dm0dMNtXcnz45E38s4XN8g2YbeMLwQskeHUWspEuRayYFZr
 Z4GiX28XI5AV6X0lmlJqLkj4hcxapw2MaJuVLQbhIy1Tt2LilMMrzZZ5NewWUMkxFZFt
 Dc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943376; x=1796548176;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EHYjarEacOahT7OsxjBfeogxrX4TqbVYPoNNyyKmQ+k=;
 b=Bh+LgFtbKHwUqOc0XyxNThKKzYA1ZXm0VwB7yqvvEXxUuT4CmWhUBtJvtCoCoGOmIx
 Fci10btwyggNEAmoUnRXzw2wndmP3cw120ETgDvA2W88Qe11kjI0QipRGVf3cyFS1WcB
 MP1GJaeLhzxqpJfEUits0n9CCYfUCMdYwJ7LwW6ZpE45dVFZmT8kTj9mj+eWZYhM0iBc
 iEQ/jT6BVo0h0l2LAetyTw9WOP0qXQJbRWOf4lvHQolymyVWMaFH+Qa9ZllVKbEx/2LM
 I1WQQQMw+m0LUnZ96rwcHbMzPZtKOEEVoS/zxP7BSssfxuoWEbFTJXbIWm4UciZUBEvX
 gZQg==
X-Gm-Message-State: APuU4Z/j0eWMSjsIfEp/fK+CYsgJYYo8snrfbC2VLQXY5swQXn1bnWsr
 otqhsmx9GBnjnZut7emb+oNAxDvC5Vybz6W2AO4dYGNBY7UkbKNRxOvCyeXK+u2hMNwuQPa8qi0
 Nnm4VoCHegliiyiykweKAG5y7/q699sY+hxOLTjbcfHD+FYbI7pyNgaXNARsHts7Xw/T85sQ=
X-Gm-Gg: AZFdTZdBVEEWtaHjXGONUski7UCwXMbvJ1NZUsTNJo+1sq+QPfYRWkKyM9sul+bfHyX
 ceWawpXiIf1THFTOZNR9wAe/W80TNpmS8e2M116uqP7DNo97jixU9YrBxEKUEpuYLQt9YobGYS4
 2PgSjhEDb1VLDH+Jgj0BWnYjBGARD1wNk2fZp0KkZqOQExZ9M2dEoaIlNTFuJYe6iwutTo4pIbm
 rwtPuECWy++lZExn/7f2PBeecaExie6zCmLz64RJvKv8Lxkgl7d/ieYIjNUy2x8y3LggizCU1XN
 Uj5ae3n/5R9BplWdjEcFfuTHzj1X//IaYmDHaQbcqMO+3nGudOrroA9e0rRdHq9QcJkx8vxZ67+
 ZeVh/om4g/qEwDTKEZnuJJe/bbOpXNeCU0Jdk+zDYeXef3EsP0QfveO0Mc4qEj7WE9bP1WITy7D
 ZH9pyQFsK36G4=
X-Received: by 2002:a05:701b:450b:20b0:1b5:5a76:dfea with SMTP id
 a92af1059eb24-1b55a76e18emr41282402c88.0.1795943376383; 
 Sun, 29 Nov 2026 01:09:36 -0800 (PST)
X-Received: by 2002:a05:701b:450b:20b0:1b5:5a76:dfea with SMTP id
 a92af1059eb24-1b55a76e18emr41282379c88.0.1795943375844; 
 Sun, 29 Nov 2026 01:09:35 -0800 (PST)
Received: from hu-bhaskarv-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm67356910c88.15.2026.11.29.01.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:09:35 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 14:39:05 +0530
Subject: [PATCH 3/4] ufs: core: wire MCQ into probe, operational setup, and
 command path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ufs-mcq-v1-3-1a9552f4993e@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfXwhHYZ0nroFYh
 dpEd22aH+dGHhwdzl51prwbLoAWmnhazGYQdFhSNzBTnM9KtlZy1r+xDaC7JIsE61rPuxHcQXg9
 LzlYSWrD0wi0MqIP8e51z9LD/bpUxTg1k4Zd9Uc3CS+XlgvjvGJu2nQUv8SwJBAicAlHJI7cWm1
 w3CZpILiYhuus1hCMxuJrtFgNqcCmqYrkKVvwYs2otAyLb+Ttcqos1LAKu/RmzlLN9dlpU+vstB
 0hY8Y6wSGiPwV3oJKpdpB9ffrUGi0XpEDvw+IT8QHkk6yMgraqjKLOwMU02tNHwFUT2vVD3Nt2K
 uScT/WI7m2rsPBwGyant9la0RiakN/nztJa9sKIl30XmZr7EQcbBo4wOk5VEHPbANoWu8GNb29q
 L/7aHasFs4hjLCgCcJo0dzzJL9wxm/WTYcR48UqgOw94ybf15Vz0WV/hOwTpMcEkRwbWY8LWsVr
 ZlTtyDBcHvpX3whgoUg==
X-Proofpoint-GUID: zhGVJwgN8kHP47Fvt3TWkYNzf5jMXG-V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX7xytXksuLdKH
 V8bRZWXj/vys2yuRNm0h3mtuawFcOOZ+KNvyIcE+tOcO7SDbz0n2hXLDng/XOrGSPoszA+CZ0Z8
 TY/J/ECKsSPU/1wJGSieGuv4kqy0GUk=
X-Proofpoint-ORIG-GUID: zhGVJwgN8kHP47Fvt3TWkYNzf5jMXG-V
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0bebd1 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pZrPq0XFMnp0YN7T7BoA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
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

Detect MCQ capability at probe time (MASK_MCQ_SUPPORT plus a vendor
mcq_config_resource hook) and gate it behind a new "enable-mcq"
devicetree property, documented in
doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt as a U-Boot-only
property. MCQ is opt-in rather than opt-out: a board must request it
explicitly even on an MCQ-capable controller, so that existing
boards/DTs that have never exercised the MCQ path don't regress just
by picking up this driver change on rebuild. A later board DT change
can add "enable-mcq" once that board's MCQ path has been bring-up
tested.

When hba->mcq_enabled, route the transfer-request list base
programming, run-stop enable, memory allocation, command submission,
and OCS readback through the new ufshcd_mcq_*() calls instead of the
legacy SDB doorbell path; task management (UTMRL) is unaffected
either way, since MCQ only replaces the transfer-request path.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Reviewed-by: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
---
 doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt | 12 +++++
 drivers/ufs/ufs-uclass.c                        | 68 ++++++++++++++++++++++---
 2 files changed, 73 insertions(+), 7 deletions(-)

diff --git a/doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt b/doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt
new file mode 100644
index 00000000000..1e1152ae0e4
--- /dev/null
+++ b/doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt
@@ -0,0 +1,12 @@
+U-Boot UFS Multi-Circular Queue (MCQ) opt-in property
+
+"enable-mcq" is a boolean property on a UFS host controller node,
+read with dev_read_bool() in drivers/ufs/ufs-uclass.c.
+
+This is a U-Boot-only property.
+
+When present on a controller that also advertises MASK_MCQ_SUPPORT
+and has vendor glue for the mcq_config_resource hba_ops hook, the UFS
+core driver uses UFSHCI 4.0 Multi-Circular Queue mode instead of the
+legacy Single Doorbell (SDB) path. Omit the property, or leave it on
+a controller without MCQ support, to keep using SDB.
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index d1c9129dadc..8544d106b9b 100644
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
@@ -709,6 +732,13 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
 		return -ENOMEM;
 	}
 
+	if (hba->mcq_enabled) {
+		int err = ufshcd_mcq_alloc(hba);
+
+		if (err)
+			return err;
+	}
+
 	return 0;
 }
 
@@ -915,6 +945,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
 	u32 intr_status;
 	u32 enabled_intr_status;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_send_command(hba, task_tag);
+
 	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
 
 	/* Make sure doorbell reg is updated before reading interrupt status */
@@ -964,6 +997,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
 {
 	struct utp_transfer_req_desc *req_desc = hba->utrdl;
 
+	if (hba->mcq_enabled)
+		return ufshcd_mcq_get_tr_ocs(hba);
+
 	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
 
 	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
@@ -2240,6 +2276,24 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
 		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
 
+	/*
+	 * MCQ is opt-in via "enable-mcq", not opt-out: a board must ask
+	 * for it explicitly even on an MCQ-capable controller, so that
+	 * existing boards/DTs that have never exercised the MCQ path
+	 * don't change behavior out from under them just by rebuilding
+	 * with this driver.
+	 */
+	bool mcq_capable = ufshcd_mcq_capable(hba);
+	bool mcq_enabled_dt = dev_read_bool(ufs_dev, "enable-mcq");
+
+	hba->mcq_enabled = mcq_capable && mcq_enabled_dt;
+
+	dev_warn(hba->dev, "ufs: MCQ %ssupported%s, using %s\n",
+		 mcq_capable ? "" : "not ",
+		 mcq_capable && !mcq_enabled_dt ?
+			" but not enabled via devicetree" : "",
+		 hba->mcq_enabled ? "MCQ" : "SDB");
+
 	/* Get UFS version supported by the controller */
 	hba->version = ufshcd_get_ufs_version(hba);
 	if (hba->version != UFSHCI_VERSION_10 &&

-- 
2.34.1

