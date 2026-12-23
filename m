Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E368606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TSWz0Z2S;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZirZbx/d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e74isFxM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 057F260B36;
	Wed, 23 Dec 2026 17:57:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3JPl8PkXCdqV; Wed, 23 Dec 2026 17:57:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F344F60B4C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048622;
	b=IM3ZbGMQkvqFPR0nslO8N9wloherw2PMB0GkpqxqhymGNkI+TiDnWZLEPUhm5pbVP7jV
	 JPB/C5aRT7uSMrI6L5PKU8RHBEPvKPIUL4zRVhHUOG/qcVADjHm+roHmFXbJ+Jg1i5JpP
	 +QF7n9tpxz8QYg9Zi8eBniOaMorAQwKO9ZaNvmEEqSkbIjhtH7ApBc7HMTSdMIY2PXteg
	 AccD682hfYn6UjggPJkc16J+fc/TYU80GUaFaesvALoP6hgF+mFRXgAMS5LZljzriPBbp
	 DbG0eM1F1S/R1CWIlcJQkDwas3+HlMi/WtBCYJWWkK+nDgsY+Vj4Zkki1GRDV5b8T/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/46OFG/ZmxRz3R8O8vXJdvccN7TAsqiqx8e6lMq6BFc=;
	b=l3/HW5Sz6u9g4L48qkOrntt10M5agKxpqcjVrks/nKZEwhddIxzmwGGq8u3nIzvYo1jP
	 7t7m5vrcC5wh/oBA+V3mpCUSbRHXeuAEg3x03GG/Y1UbCXPdbIzDnfyuti50wi361p1QQ
	 Kthm5XhtVAQRZSXkV/yiKVuPCkkEPGzWZoNracNkvhy6vtVscL7NHAdx+R1tJc0FnLQ6D
	 EUQZKD+Rc4JC24zRaJ0fx3+YU/FozA/99w6xVqgc47kO2e0/Oo6h8u1ttbJmzHECeSund
	 HcyvhS5oBIPtz92kJu6Jy/2mLfkM4DKezvCWiT5XGieQPLy4RqVsj3FipwUXoZ17Q8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048622;
	bh=/46OFG/ZmxRz3R8O8vXJdvccN7TAsqiqx8e6lMq6BFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TSWz0Z2Sb7Tim5Kpz5ASWnrHon11uKHTbz8efloPqgi+RWbRsJLTcaPWAN6HTidCC
	 MUdEW7p0OUy6GUtKCdfTOR07GbYgx0d2jKn1GjQP+UB7QoQi18W98WoHxJoc61jXuZ
	 kkHYb8IW39aZ+hG4pef65v3hQQ18jEpE1F2/VYoLriWydwPQXkKVn8cCsmiRKkAsYr
	 /vcoOeYxgQpe7aSIRbM/cZChWUsKF5JJS/SzH0hdyJYqUDGlEof5pMZmPs5IZ4/OuT
	 mXuefdLqRuewNDLrgNxoO2ST5TJmJzKI2H/7knwXUajjNl1ltVbIe/xwwSH4VLirBT
	 HCXegC16p3WJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F344F60B4C;
	Wed, 23 Dec 2026 17:57:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A41FFD3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 95FD680AD3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtzTzREw39_2 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:56:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B542381022
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZirZbx/d; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=e74isFxM
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B542381022
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:58 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpTXe2941395
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=/46OFG/ZmxR
 z3R8O8vXJdvccN7TAsqiqx8e6lMq6BFc=; b=ZirZbx/dVS1MwaNfa5dlFRRh84i
 UHzUuUtr8LHm3YFtuXalJlLgkh+TbpCrMFooyzyy7Vw2kckAEJODuGZvqa1SaekU
 yiTb+YiFZk84KfyS26C4WKj0u34xLFnW6N92nau7IYcaYDdwIzGGi7TPeuQH4VaX
 kbwFweJXmMv3Y1hXdBMHzZGe2iD/uXrJHhu74QKhxCI+rCNOhxlFmvfm0sfmDyEQ
 mvT1/RbmUMY6DmJ7GAGGvz2xmGe3SfXzz/KCv4Zz8DVM87ckpn0P92xQwhB9dm0e
 6ub9KDSc+Ahf9CQoZmhcDfoXV3NdUpAQwiLBfD6MGVU653clqhTpMuyQRuA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgc0m8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-383ec96a7deso3803409eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048617; x=1798653417;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/46OFG/ZmxRz3R8O8vXJdvccN7TAsqiqx8e6lMq6BFc=;
 b=e74isFxMWorNCvwSph6pzNf/4Zgv/6PWkKXBtawayRl9spQioCwpx5Jyv8AnyEpJ8X
 fgoUa8mFq3rBceZsHHroWUVv2Dk0DV+HnWano+6crnjRDGyxCPlELjRJYlv+tdhazWaA
 FeiduEErAcM27JLH8QfXFzkYnsmzNCTZZ9EZN2CnNrkfSZzwVpLIQI7yn25m4VGFQN3e
 xeGpOwB7E8rOegekhU1flVrISkoPGNdxymnNmR6lw6X5qCpGF6ty85FHE7Si4/gtHk58
 mRKzJ8go4PctQZ5KE2pJ3F4vDW30VtwoyKG6TAM1F89Hc+WJP312ksuj/j6PV6V5I/l+
 kY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048617; x=1798653417;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/46OFG/ZmxRz3R8O8vXJdvccN7TAsqiqx8e6lMq6BFc=;
 b=ToW/t3gTuLksu+SeBaieYiBOaz0LfNIsab33fV8GfYzafPwjgUCxokf7+Lon9vPzNZ
 JvHI0IFevlWApACy0ha2Pu38C3PZaZo+6J7zcwoXK/F9PTYe4F3MmODMW1k2Ix2DJ6Dd
 jAG4fC4uNWrwpWmPFlX7dc9JAKeLEnFXhO1r9fGvQHKDZbiwA8mfHYgWnYpdBgCUkjMS
 pgzLH5hJyneADtZK2TKwPAM58Lzu+zEENnKSDr9VEJUpw1rszbm4eeHeoLTrPrbi7hYU
 NI426uMK8PaXcPK36fa+BE0UfkegJqCRu+s6zhWlhApWM57qGgQwAM0qEXwOqfk/0q33
 KQWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHR+jX7vOCoGhGiDL3PkZhXfmyULzhNqe81r+nbB0EwKeI4s7AveV9Pls5Sf9uKRMLT5XNRVg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGjiAP4QZIiJEla6uq2ykflmwN2ny1KRGamqld360+jeXEPmrND
 ZPKQ5KJ+EoNmkp3rngOZAJKyKSkrbLyIiOqadPQy/eGAbXqaSZk94sjP+xVvNEi6UiMT7V9n9FD
 PgxPANtj3IFKV8PkSVukVOpJkdEJtMtgggJKVvm7TzkIM3L3gBmULxqhiXYcdxOSF+GiOCzQ=
X-Gm-Gg: AZFdTZehKQ65Gt7GoxvDNiDUb22DGRDV1lHmX/UYFSEXDC6bf3w7EMi85zNhAt8Obyx
 Ut2eQM/UkMtCeuflBqhNeBtq+bznMZbZnTovvYTONd2xXNEpl3+suWeauvP7/RvTXuEw6q+cWZr
 uf1NMjcGgIcw7PkzGl1KuFJAggJP7yCyllyKDeFrW53OWpksxEDx57wvJH4+aYBHNs4Xql2e07D
 KqBG6CK+r4MfH1wHT0JpgXZLhtX2vgx+t5qukfeVm3G+D/Zv52L37wBX0VDVIB0o8+Amd40/gFT
 z79qfsico2O3K2lergb6q4gNfO06OI9XXYjHPX4sbfwVZG+WFYyAeHigYeii8n3v1eF9IBgeu3S
 l5x8w1lFjh9cx2VKUbS+c9fJSQL8BLGgWWjN8QoSzPThfnbejsPnDXZRM2L/yMeIDashqfD4+bN
 ABSJIYg5SgcWwLFN2sWEBWlHgGe8Rz5Lt7VEQWeTlklVAY4AhIDdCS1iKfv7h9uI2tjksBrQS1X
 Zes5ys=
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id
 5a478bee46e88-38d0d545ebfmr3628022eec.29.1798048616633; 
 Wed, 23 Dec 2026 09:56:56 -0800 (PST)
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id
 5a478bee46e88-38d0d545ebfmr3627973eec.29.1798048616091; 
 Wed, 23 Dec 2026 09:56:56 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.56.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:56:55 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v8 5/9] qcom: smem: ignore partition entries with unsupported
 host IDs
Date: Wed, 23 Dec 2026 23:25:38 +0530
Message-Id: <20261223175542.2916764-6-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
References: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: O4Rd3iPPsgILYHaGWRIYjl2iRE0_Rc3A
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2c0b69 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=LocVffI35S0ainJqWQMA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: O4Rd3iPPsgILYHaGWRIYjl2iRE0_Rc3A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX8hdPGSrt+DlZ
 cDgEolBp+tf0Cg3quNY3QBcbAupEWAsnL+f/OGsBuUkYPnm3SadL6Gzbmpk4MDgmJZs1yTqmcuT
 1LN99Nxsf5gOO4sDDOT377CPoPGMi2M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX+l4Or4Frjpng
 erfadL/CV593f1UxaP/VHKFwaE8blELnNtBOWYZ4vh+7SOCJ2VuVSYFg65CJKPvrnyugKcVpilw
 gLtq/yEMGBOO45O7cFJBEVeVkGkymPptqjGx9FRMRv2dbdy6h/77RzpStDrRMdTvUBraqgxBuCG
 s+yWY1jlfdjv8jdDjrRT6jzVaaUpjMDhVzPxReQSeINr0157DQQ6ehmqJAbE9K98VzdwQVgscHm
 Uhd5Y/SMgNkVsdfwESESMCP2E/OIqNpGPnNhtfQ8ar9ENNyrfZ/FhIaTPFe4JGMTdAzveccirmX
 CyAVQcEKultp6P36Tv1ZmCMRZzViCfXFqD10G1nvy98AhbxexrNqdmJeUd80mnPaonojrBudn1C
 0ksvohubYBaIQuIy3LHpJyvnI8gbuIkIoRWEihsAohJv5YkVPNR3y4dC1uzBZ2wOHqHp6PQsu7I
 jzatoZD8qwg2c6G2S7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shikra and other newer Qualcomm SoCs report remote processor/host
IDs in SMEM's partition table that exceed SMEM_HOST_COUNT. The
current code treats such entries as an error and aborts partition
enumeration, preventing SMEM initialization from completing.

U-Boot does not use these remote partitions, as all current SMEM
consumers access items through QCOM_SMEM_HOST_ANY, which resolves to
the global partition. Supporting the larger host IDs by increasing
SMEM_HOST_COUNT would unnecessarily increase the size of the
statically allocated partitions[] array.

Skip partition entries with unsupported host IDs and continue
enumeration of the remaining entries.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index e20523e2cec..7a5a43e1274 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -936,9 +936,10 @@ qcom_smem_enumerate_partitions(struct qcom_smem *smem, u16 local_host)
 		else
 			continue;
 
+		/* Skip hosts we don't track; other entries may still be valid */
 		if (remote_host >= SMEM_HOST_COUNT) {
-			log_err("bad host %u\n", remote_host);
-			return -EINVAL;
+			log_debug("skipping out-of-range host %u\n", remote_host);
+			continue;
 		}
 
 		if (smem->partitions[remote_host].virt_base) {
-- 
2.34.1

