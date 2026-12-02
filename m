Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2D0606A32A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QFv9MK30;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vk6K6Km+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wn58K078
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB43C81010;
	Wed,  2 Dec 2026 13:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NIudTVA0z4Af; Wed,  2 Dec 2026 13:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 06E6980FC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218221;
	b=anbCH+e9xNFLEQTquJZGg0GzheeFVoEmNj65bRRhRbubkp7NbBznIO4wt2mhQ3R4b1l9
	 TPjSiUWaq218tIcOlXbXSkZ8OmARlX3fYtZ3D0TOvCFnVeLhfX6vb5rrB/G8ooeJfkkty
	 HNQu2MZPB7QLYkHCQaAXrYxWB1tFWfo7Vpg999Tl/57M+Eg06RqzIDOXhDgBg5N657p1V
	 PebJCfdU6lTkIcnnQC/BCmxjALl5le+ph01TvmIoml2IrOQVBxol6iEofnxxaW0Zenf42
	 VyaBPdjki8O5M1MPoMkx+jUuZEOAvUSo6x6ecagbzMWySTdfbT5JN6OfF1v1GzgG9fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218221;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8zuQyrT3YGTjX/n6VoeG5l5DZO/eIeZJSsjAQyqcumg=;
	b=ORGMq78Msco7LCjYHh0U0UPL/+OAZf8YWOrhNlSTZVaO5xJaPQYMLEQyFzaVih72ClqA
	 IvNgyi0m/hxJB4BtSgw/Om/04chONfqhwIPiI01Jz+w8J2XHuDHYxipSl6M5eH5BMHqPr
	 /67YtSY77aAbPYxvw1r9pQDKtUvPGcDUTYxQ3S1Qh2IZVlEmA/C3fwWyQnNebnaVI9kAz
	 NeZJD1ynrCzgv9y4JqON/BY9jBs4ACv+bVCm5cmv4dgiy7NRGHMNWQ4WSV6qaf4sRIzp5
	 DVOi4wO5IwdtsmnjaaiMX9icVz4JtaFbmmXDqyNWcZxX0k7vvtrZxiq5KGexrrKfH2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vk6K6Km+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wn58K078;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218221;
	bh=8zuQyrT3YGTjX/n6VoeG5l5DZO/eIeZJSsjAQyqcumg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QFv9MK30MGdmtHFCvUzq8uC1rdIx+uMeA0JvfiWD/inmTDzZMrlapFmPla/Z5x3Hc
	 SyBQQKPPjvgDJQ84PavTmhssdmcirHodBdLEChKImfsuUHG8xj9YhCug7gCzAZhNzT
	 zzm5ubmEtAeDZOOERqpAkxVNR13aoHTkj+tukIvF+5Y9mbkv/N2TwmtCSRrGhSbYIX
	 LLSYYVAPUtg+l0GkoPWwEkAVik+NeHR37gsemepWO9qnwREP9TyGS1eH+eP+EGAWm3
	 QPOlO8r346En9mZYzXsuAHXHTNUzIVxSD8VNB6DZVGa1G9dBvIMILvEnb3aq4qeU9e
	 J+eVlhGzuVCwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06E6980FC6;
	Wed,  2 Dec 2026 13:30:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 167CF2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F039580E78
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1BHgHetCXbyQ for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 05:31:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA3F680C84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vk6K6Km+; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Wn58K078
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CA3F680C84
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:13 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uHb63686854
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 05:31:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8zuQyrT3YGTjX/n6VoeG5l5DZO/eIeZJSsjAQyqcumg=; b=Vk6K6Km+E0y4fTkR
 egwP7cn/zO8cIzRrHd6y5teiyPCswSfMTVwh4N822ADvcVlfnxzSCrSB+CzAYi/Y
 CH/lgqk4E1K3FGPKY6wIxgVgy0YJ+yBhRAdfob2pmpL4pe/XMbWts2/jsZ0XGxmU
 sC7iyLM+I/ui+KBpesVwd66BFyxkIhG4A2xCeseCuZTOzysXXngyNK86DZFT5g9P
 tqOUUIEcy+H1Hcc/idcDymxySS7ACsulkIom0Fyy3Ot89XtWECpAk11HxCibIBw1
 Xmujk6uyX4POzHYmKF68oVfE6eNDbCP5wV/a8AWLAj+qnB7gZ/83zOAfztzclnhO
 bMsnZg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k09usf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:31:12 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386c4e8b81eso800618eec.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 21:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796189471; x=1796794271;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8zuQyrT3YGTjX/n6VoeG5l5DZO/eIeZJSsjAQyqcumg=;
 b=Wn58K078lRGjQIGUCyQHVZaF4OlQ4Fjd1OJXHeDZT+LLFJ2XmqG6ERiJEWZaFV08M5
 S58MWtg5ni9WYUb9e267kMGu95v53Ec89WwUZy8fIAn8Vi9ZlF3vVPyuPU4iyqjxog56
 O6VhVn8UetrKNrPkliarXd4KeCUs0Jk4XQ7xKQsT96suBQ6d4+DhaaIRAGFZW8v/Feaw
 FzqwRiSSUZfpdh8ceJ6ekydE9hbrT/wuDyX33uFCGUxeoXK0Ddz1kDFsunwxwXNWTilb
 jZ1Dm0aF0gff3dbwxl/M2WHLQF3uZJJ2oinGd9YVI0WE4HM5KTbIFa31mGz6zOyfN4Fg
 xhzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189471; x=1796794271;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8zuQyrT3YGTjX/n6VoeG5l5DZO/eIeZJSsjAQyqcumg=;
 b=mPTjHtoTx/FgTZ43gr1iiti4mle8hCEzzjFRUlVj90ZXADXQbPE2Z4zdnGRP++HN+g
 3w7auly9QPrbeGK0mBWqomLmUw3Bm1XTYjpkv0P5rhC6X6mKAk6ZUS5KbDvNLekSIPYC
 GreAU+yA7l1lvOU092F9jW/JzZDmZydW0WN+0/+qq667QMHFfItmpC/JuFTHPWoN1jQd
 66hew7WQ6PzdFTaZ+SRp+sO7Y150EctrqgCkKbkeWPzJOHwlUIrMicGd6SVBAuyGG8UJ
 K89VSpHvpIex5K06Tvzvj6kfs8MDjwGH5svDBy4Mbn7PoH749R5a5wxZ96N5xx4Eq5FA
 lMjQ==
X-Gm-Message-State: APuU4Z/ySSKmR+8Ia76na01Vo+aqr8eDpS50hb1cN8sZJe4hDrX45Xz+
 v/Zk3dJ0BHq+xya9OO8qyNWr0J6VvLg25TjLMO6iBIOk/CdVWWx7dbT7n/qaDkIVwm4yqGx71ov
 bOneFu+BcD3KMFpreedYYdK+MtlZhINbnhbeSZKsWVBV07Qz5eMa9E8+Jjf6l1G3Z0Krzhwk=
X-Gm-Gg: AZFdTZfng0vy/7txC5PanyXSDYo0onBU7H68SjE3OVM6EUpaNS2Lv3wASTgeYFwhiy7
 J1Ajd6AV4FvHn82K+b1gJf/Akq5JAHsMqiWPNIGc5vsf9iVN4ZCNVz/9wbgdyCuxhdHlvB6/lKh
 2kLJEPegbZkTPmUKpM87QzpeItTmqA5RSW+G6mIA5VX8n+WTHPXVzbQUSkkRc9Shz4bY+Lnfywp
 nbm/w5Fuiz8K3qXvmayPmrYTxBT27q/CiVYFpUReM0qXaWrjirtkO4Hc76rpRw1dTaU12JyrBoT
 j2oVP0U1YeVvaYbLNMhliTCmM3A0j0QcEDQgulceSmx9VudG1aneyunDrj5ibnV9hq/hlLOrPC5
 kJp1iYVvrKM3IhyrI+EvG+Sp0U2tByaDSiIfWWOqUs7IydlHu0gPBAT0L0TusSR+MC9Lrx205Z7
 /jrG2a4cHiqIs=
X-Received: by 2002:a05:693c:829b:10b0:386:c3c4:b914 with SMTP id
 5a478bee46e88-386c3c4ba54mr44433533eec.0.1796189471039; 
 Tue, 01 Dec 2026 21:31:11 -0800 (PST)
X-Received: by 2002:a05:693c:829b:10b0:386:c3c4:b914 with SMTP id
 5a478bee46e88-386c3c4ba54mr44433454eec.0.1796189470289; 
 Tue, 01 Dec 2026 21:31:10 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm126872261eec.26.2026.12.01.21.31.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:31:09 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 05:30:45 +0000
Subject: [PATCH v2 3/5] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v2-3-f46da4733bcb@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX205BTKyug52x
 vW0agXlog9Oth9IBjhkW9Axzo+5e2PAI+8jSThnbr/H0AX2k5f89omntve2jsjVcGWbyGCIGeR7
 dk8S3mIAYE6f9zJPNOP2eSkuvShvNIU4fv6Rgwp8TfqO0QgJ/jfwCXwXST3khZKjYaFv+69Iko0
 kri1Y9uder3TUKYR8DO4oHPYlJU4fDB3cHEJY/lb/eaXlXV8RqwE27P795i0eX6swJqr6ohnNXb
 kzMV+00bYW/nSME74xjFf1o3jagfZQjvhr5MIPR9enk0fdH3o3viG4zBZw7TfJW0OxU6Sj98Oqj
 HZ7a/PX808aWLAz9icx7IJ3yZ7eXy9nI5wsDrYZnrFRX1QUEi+eU45eDDD3fLac9s4uVirM6TSu
 Pyvo/HPgJl1UmGudNRL5dmsUYTxzZyAyIaNJocTPPi8ncT3H4QEtDnX8e92PX7Xx6A7TrckgEYp
 LBikV667kL3utl/6ePQ==
X-Proofpoint-GUID: Qo6vS7TV8fl1J92Sa8rhWcr_gAZ4JExV
X-Proofpoint-ORIG-GUID: Qo6vS7TV8fl1J92Sa8rhWcr_gAZ4JExV
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fad20 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_uqyTnEiKDY7vH6OVzAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX4EuTq7bsPBLh
 3lLfGJ326Hsv3fiT4ALY5dGCotO1DKfDCyP3mfmWKPtOVvoNsvZa1KIcOsHlXaDCYaEh1ZX2RmL
 XrY7Rh7YOGgnK5S4HYq7u2r8IyJKmvg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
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

Add the struct cq_entry Completion Queue Entry layout and the
SQATTR/CQATTR/MCQCAP register fields this driver programs, and export
ufshcd_cache_flush()/ufshcd_cache_invalidate() so this driver can reuse
the existing cache-maintenance logic for its own SQ/CQ rings instead
of duplicating it.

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
 drivers/ufs/ufshci.h     |  43 ++++++++++
 7 files changed, 320 insertions(+), 2 deletions(-)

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
index 90cbf87a3a4..6453464b043 100644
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
@@ -445,6 +452,42 @@ struct utp_upiu_header {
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

