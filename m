Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AB4606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 13:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n1zC7fIK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EID3rW8d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdywCokV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B50BF85E89;
	Fri,  4 Dec 2026 13:01:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id epkcrBm1qQBF; Fri,  4 Dec 2026 13:01:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CEBD85E35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389261;
	b=rjTKdo29MlqlTrNocQ5LlvoIGRvM6fiAA3VQSDHNlXT31+6xMVWunLnmSJbYMjsEDZQC
	 Xbt0M2Yhk1SnZ86J/3csYZXwIFxcYznkg9C2bmAiHsPovBEVsf/ABjgefwDAo/eDcO2tR
	 uUJ6YjOfYzIvdOJOIyDKNNu1c7iUEyqpTbykh5b4si5SzJgZCHY8uVqQPs/kZ/IFqgGQH
	 OZjL95Q76vXddgHfam5Fpjtmb9VsRZM3g2GDt+E882tS4+G+LjGeFJ289OpoGcbQw9Sym
	 x906L/Fz1v1o5io6pPU+fLx1KzFEODurHGc9DrcXEC4534LmXrqnF9Azq0B/djnHoog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UbIVnL8D/L+7R6GYs8PdYCE68m4Jt2w4fxgMTUm4TuY=;
	b=G78/S2koCgvvqAI/QW7lRQwhObZ4547+yL3NWjo7prMbULUBm0P9nOJZ+d5F5GCAXF0Y
	 VsVl8D24IRKoHFAAOSmwpVI5+X674zgPA329e+ejtIEf7SQmZjuO+fqkF1EEhd4VBWEyL
	 tgDKB+93sZ49mZfp2eGmihzDbua55NmiBeUZw7u9LmLzc3+gKzD13b+hsTbXgEIISaTlk
	 QuNgecbptu9WSF+xXozz8Ruy4rTK9YA8MtqvQiSxRJdKz7uLI/YOY8AOpMwTE1TNH+941
	 PzPjTa3wTtHkf8oUUoKYuC8c8CVJwAylHj9Yv6K9FlojUdqUrCctkrHsYh7TkAYmVSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796389261;
	bh=UbIVnL8D/L+7R6GYs8PdYCE68m4Jt2w4fxgMTUm4TuY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n1zC7fIKkwUJ9oWJSQernXbB5uyB/+hnFSkYQ0uJV+JjtQV6NMUcDKuB8QYmG9vTs
	 t8bMPjFNUkUshxHgrswila5N0pA6bwV+zk2Lgenxv/fMrrpHCXi+9giIfAfEm1H4Fn
	 MMOFkvVtKm1AG0ghPkvXbvAA+O+4BbkLt5thV2zfe+rTZTkkJViTamuBBsBDfWYVw8
	 pOsTaxmOneJ2aSmnLiwvKuORYbRFQ9EPYI7yLcaU+30dQu63f8sxQWSAMbhDARwjra
	 ZSlfdbcGlNnvWJ54aMWQ5K1CSy1DX33w2DZSEl/oh0DVAqwnGZauNIc9vVeKJIivcG
	 ZiOvG63sNAa+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CEBD85E35;
	Fri,  4 Dec 2026 13:01:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B82DE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:42:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8188B612B3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:42:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8vXgG6Pj-nZx for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 08:42:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4FDD60EDE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=EID3rW8d; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gdywCokV
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D4FDD60EDE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:42:05 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45GJWS1059700
 for <u-boot@lists.u-boot-project.org>; Fri, 4 Dec 2026 08:42:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UbIVnL8D/L+7R6GYs8PdYCE68m4Jt2w4fxgMTUm4TuY=; b=EID3rW8dV/MmmJKd
 gh7+wHf+4qdmHNqDE3gwSukpOBwLRPPy2MO/RcJUfbtxOF03E89X+Y72T7oZOAEW
 GR6a6lwvj8tTvCiFuCZSfpCJXw4wU8M8F0ongG/AQqFrfkhOUCBslg2+3HkP5nFl
 mAgkl/tR+Skzcj8ObsmMrD91W0GkxQbmOxny7XX1JSMduppmlhrJLOWWos4ZdKOo
 FYF+Mbot9y7QoZjz4P+QeqN68qwL3upCcEDmS+FhyMEFwQrR6JPBvrRhQX5Q4m7Y
 rMyYEjyxWsaV2bYJCEltAOrZJvT9LqW6yVKL4wNFkHJtusWEQpltsWKvb28k9K9S
 CLQtkA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0kbj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:42:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33bf1d17dfeso144415eec.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 00:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796373724; x=1796978524;
 darn=lists.u-boot-project.org; 
 h=date:content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UbIVnL8D/L+7R6GYs8PdYCE68m4Jt2w4fxgMTUm4TuY=;
 b=gdywCokV6HDooBSx2R4Wtuf4aAso26b4EA0mFTiDyQlq454xWMNpgOIXYL9bW7xWer
 +W4hBsz3ytnd/+cG3TNPLrR4SPrZjx6GOFmIBnWIQNboEWGT8Vz/EbfF5xQ0KrXn5CFR
 xBWg0NF/3jhkBcfDXugAn9hV8rVzWzZL2x2efv0fePrHTLa85XtJ14kj4Gpk6ZaSGoaq
 sBQ/HU6kM+jkqe/X2GROrYP2KrGRwTL1gMiTYhQ7IbUwf62OF2iDn8ZdVTBQgWxZ6WR5
 pT67KE1Db1Z/TMZhZ2F+N7DyBc+U8D1dPLwYE8axX96yz7InWFPb4RIY157EGhSMa9In
 7eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796373724; x=1796978524;
 h=date:content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UbIVnL8D/L+7R6GYs8PdYCE68m4Jt2w4fxgMTUm4TuY=;
 b=pd+Jut7nNcfUGtFMt5lIPUrc1xxHfE8FaIunz6irJP7lYEdAGNz5PaYjWeB6iLuSKq
 fD16rhajqx0nklWzdvBdKcahwuJ7OKf/m5vK0vW9HepymczE7xyv/+zW/oqkZmGt2/1b
 IEuiAmZglOd+xGH3bw88jr6ExUNLSMnK9dNRuSIDecAi4dL4q+zv8X9eMOxZrni40MEH
 DszXQNqjEcD+DMpnHkrX1YXg9M4F1eib3IIxSNUzAzRYpOKRvwuoJ9fm3nTPwpBmKlpc
 arMlJeVVN9FNWeUyc38VmLRZxWgutPS09m4tCd6xHvpKCtJ0p9EabDzLMBewFvodQqCq
 kqrg==
X-Gm-Message-State: APuU4Z/gdHqgmE7MpqdVZGnv0DeFdxexpi0wySFCwu+kOQYaDOFy1Eso
 VCidbXc5Fz0JJKPmvi3HW28lK3lyq6KeMc/KSG7T9meN+uCs4gZ3tvEbrRAuNlqMDDG0T7Mbuix
 B4g0yf445BO6iK+F9RmDt/gUPr8AQfZK1krYpyWC8SpBRWnhe/WoluE9T56heQXm7wy/K+sc=
X-Gm-Gg: AZFdTZeFRpoQglS6zK6YRSrgpXU7xubfbIl9ddWnPor0n+TjPENhsp8cjYN9u3GrSRw
 Lb2onumT46XOPkha7AVQ7co34WTlhKpm59CwvBhvVU74RTL+UctvjN0Ho0Kj0xJ7Xo7MI7ME/jS
 ZXusIMmHfb2PSf4FqCyia7kXdvIBvY6WchFdO4H+MG8X8IDJIrSZh7CFZr/EJK8Hu/X7eSIr4cV
 GIrknrIqHYuAyELcTWR6QAZoKnEKJ4QOPcanZafI3GfP6SV7jsSLcmxpaaAa8lpxdFSAbz2MhOb
 G0a0xzpzd+sqNZ33jylCYY2G/cA1BeP3tAJB+ozs1xw+l+GiN2oPIYEq3swwz5FplCOteherVcF
 a1TM8RdKGy9QV5mhXrNPVCMnmALZzjofSbkaLOxmOpM2KduWEBml29gZS4MfMgC59jVwahfBb7R
 pDhW2yODbmOs8E
X-Received: by 2002:a05:7301:d80e:10b0:385:1a45:47b3 with SMTP id
 5a478bee46e88-3875206638bmr2207597eec.1.1796373724389; 
 Fri, 04 Dec 2026 00:42:04 -0800 (PST)
X-Received: by 2002:a05:7301:d80e:10b0:385:1a45:47b3 with SMTP id
 5a478bee46e88-3875206638bmr2207558eec.1.1796373723752; 
 Fri, 04 Dec 2026 00:42:03 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.230.144])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm5865823eec.25.2026.12.04.00.41.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:42:03 -0800 (PST)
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
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
Subject: Re: [PATCH v3 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ)
 support
In-Reply-To: <9a2956e4-3820-4c36-ab16-6782ed9ad1db@linaro.org>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <9a2956e4-3820-4c36-ab16-6782ed9ad1db@linaro.org>
Message-ID: <179637217605.12666.3853126103603881027@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Fri, 04 Dec 2026 08:41:57 +0000
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNCBTYWx0ZWRfX9evCD29pLcUv
 78Gnng0dZ55nbcX3NmQftcKozqI9NxgkI8Ss85NTW1vPFXCxrgfeOSyR3opoCnw1RNAEOAje1ZB
 n99JA23HtWer/aubuZRQIpTFwtZZv7RPA5BmbBQyrpZfCS9S03LB0oJm4B8r9N731lTZtZxMVDn
 sTo4Q2DtRGXb0AHUlX8OF8hRE1eQ3QX1B8bdTarjWvSYKBm13NqQUtsyndwlRIC7GMxzpQ/B4iw
 TOj7iyLlWs+oc7YWY8TSKzbfqtskuM11eTMOBXjE3Lcl3e4iR5OS6IXsNZmICrvR4SoWVyOTY24
 0z+FUsHBmqxrJfmxEjyGj8Hzdr0HthrZgHFAECg8+skpbUiSZdvGspKpCDnkOpFFMwS2o/Mg8xn
 n2dTU8f+xyhZfV33kVyn6AI6xsn20Xk4DDuwDXgbw+oBoZEzd9Q9gZf9Rbk8fx4LXhsqDXm9Kox
 peyhOywEzHDI3SYo9sA==
X-Proofpoint-ORIG-GUID: po96BqNmQC0cJL_otckSe2pg_6Jv7Oaa
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b127cdd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9Goc2DGw7r6NbAdAXxNxgg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=PgtErePe3A22V_TK1noA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNCBTYWx0ZWRfX2m5suiJ3rF62
 rc9zkSwRzKMdcHzQsZP/zlLVwwB4oKIVAEilG4YiJpMI9G7mYmqAALRoDyeyRMMh7cA2GmIBOvw
 +CnewwZgHy4rkLEBLvZqxDx0iVnS1Pc=
X-Proofpoint-GUID: po96BqNmQC0cJL_otckSe2pg_6Jv7Oaa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040034
X-Mailman-Approved-At: Fri, 04 Dec 2026 13:00:58 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 09:19:10 +0100, Neil Armstrong wrote:
> On 12/2/26 14:27, Bhaskar Valaboju wrote:
> ...
> > 
> > Testing:
> > 
> > Each patch builds standalone against upstream main with
> > qcom_defconfig (ARCH=arm64, aarch64-linux-gnu-), with and without
> > CONFIG_UFS_MCQ=y.
> > 
> > Tested on the Qualcomm Nord SoC with CONFIG_UFS_MCQ=y; its UFS
> > controller is MCQ-capable and its DT describes the "mcq" reg region:
> > live I/O over the MCQ path, and the SDB path when MCQ is not
> > available.
>
> Before merging, could you test it on older non-MCQ platforms and older MCQ
> capable platforms ?

Sure, I'll test on an older non-MCQ platform and on an older MCQ capable
platform, and report back with the results.

Thanks,
Bhaskar
