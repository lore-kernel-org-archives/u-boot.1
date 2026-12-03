Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A4B606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=axbE2Rhn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DxtbDCsL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlVeNTc6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDCD7616F0;
	Thu,  3 Dec 2026 11:42:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tvDRleEp2Oz3; Thu,  3 Dec 2026 11:42:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F0B64616FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796298138;
	b=ZuFQzd2i5PGsiJg2sK4P+4ThzwrRh61bxIzBj0Wphtyng5k8687hzOxKdVwzXEUcB7jl
	 IFULj8Tl5XdkaxG50x8ItpkavKm5gPxSUdXq4/kwtCXDJTL6xD0/jQ28B0oHtwXsacjYM
	 DwioIlXHknJmtjCPJ2Dh/uW5A8uQf/liAHL1+im40AhWj0FJwHI3uuTM0wrLRbJjTw6iz
	 m3jrluf0+BTehow8uULcUof9l2sxRpJK22XB32F9tpN78J72g80R3NzYZXWb95W9jgSyH
	 IEQCTwyb79f6jiPuqF+qTdFLLPPNSrohH9eEID9+zRrndy9I28zcIku9ufoM6Ocwxvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796298138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:X-Google-Original-From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jnyR6douydYctiVRPhsirfCAq/eqZcmqPdqiYehTfbI=;
	b=QTia4+BwmiYTrzygImJGdN8UDqBfdcuFqGXOnvgaDRq2UgFDHdJiI6SDR/DiXby0Idnl
	 HqgsteeeuQ9RceUAPI5nckpOYEw1NVvxIqJk8OA/ZdPhqmiatUoiGF+RI6vtK1maLnT9h
	 QUS0bzv3FIgIXyVlu41lNOuZ30he6BS6vYBRTqsEeTFUefzDWVAW9YkDjAa3mJ9oqkJ3Y
	 F3pJRm5TojlZxtMgHUR0AEMYj7IAhvzDXQrNNgwyjK7lr23VX7NZNZUQ81OPjl+HPU7m3
	 SlZ/2TWNW7hcR+mBQ8RgVHhi05bXjk3ty4wUHaeiMEjuLlVSJ/2G8WvnKZOPZvOLvwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796298138;
	bh=jnyR6douydYctiVRPhsirfCAq/eqZcmqPdqiYehTfbI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=axbE2RhnCNNB+hNKIRQ8uRkeya9zTiBGgEPkwcEjWVr6o/M8hpFP92ZVpFfbbwA32
	 V2iVsV+BnDSTPPtH47evaFvKbBegoDtC07sf+HKjySljjPYtCbFeKoAagz35LrTjEr
	 vjEiL10aAImkQjzRR4vhj9RtrrJ0k9CH+3p4utEyugrzCF+tkNcip1qL1j8CZNoGUM
	 FVLDUBamxwGmIGWeH8MRSOOrJ1+4BYxqwyJC+7O8bxYfkECiFmKFg2XTMWB5s63uMl
	 JHK8nqTwAChwBddquSw1KIU66c14MInQGw5RJtjxZVZpYgjzXssqlkpFISHOZfuy55
	 70mcyJw+FpUTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0B64616FE;
	Thu,  3 Dec 2026 11:42:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ADBBE2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 945D740A50
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DHfzurJXMA75 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 11:42:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D89E40A51
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=manikanta.mylavarapu@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=DxtbDCsL; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YlVeNTc6
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1D89E40A51
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:13 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGC7i3965964
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 11:42:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=jnyR6douydYctiVRPhsirfCAq/eqZcmqPdq
 iYehTfbI=; b=DxtbDCsLBssR3c9dAedhIRCWqgw5AYcqaH4TjFWlya3DPDHds7R
 gPsCFi4ixtz+mfiuaBPy/MuL3k+jfHcZhEJBb6/aCEuJ58BQM53KJl3Jftikz3mC
 u7+B1ynwBWsU3lIHKHpTQlKEzWdt45WnM6s/Gb7cQuX7rrobfWraImvWWsmdn1Qc
 hx/QAQkp4eRT/PLt5dYeSEZT1KZRiqvzcUi3cA6+N32wTgxFZEGf08L3hD1MqR5S
 xou1HJlGbPyt656IBkpOk+KNI1iH/c7qzXJULkVbmG2k+v18d9thMW+MuUmbm7Tq
 NFOFFsIlhOPhCEFkHAOZsNMSYqRYUfUj8oQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395ham9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 11:42:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33713e5e6daso20835172eec.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 03:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796298132; x=1796902932;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jnyR6douydYctiVRPhsirfCAq/eqZcmqPdqiYehTfbI=;
 b=YlVeNTc6OEeXbH4ZCS2nnVPWIXkAxWiL+wWKPonnviFMvVmncCgtoXi8nQLMUGa8WN
 kyo83QRULJIlEHyfHi8FjxwfZsq0uC1ClrROHexqRdRwYxVzWJvwdtTXAFY7mK3qoUTT
 wrU//xp7Lua4mw3F5Y5RyhB9B2Mzkarderdo1EtEfb71K/CZ4xRe6CFMzzM3PODplMj8
 j8dQiAYNfwRlYK5R9PFw3dlY2ymC5iZtpZLltihT9+UAIrvUXCoB1wRg954DdSWaO8DT
 VfMssi8PawZniAfs5s0OLcksKF4+RcsQ/GwfXuS8Pf5aTEOL68z1IPHT3rBBhAa1ndeu
 4Trw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298132; x=1796902932;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jnyR6douydYctiVRPhsirfCAq/eqZcmqPdqiYehTfbI=;
 b=PvlO0YME9ltKoNFFDt6JAH2ljetl8g8u555bYopTblTD5OuKfhyIQnvTQLQnNwfv5G
 1EjrqTTixq30RUJwBHAiJMObPg2xv2JKBqle76F/Q/LT0bQzsFZHfKt4EPH+ZiTsiPoy
 yNqCYyCoRni8Yn6nWDMSAVJabtQFP8K5B6OlKY/oxVlire9Qv9+LY0EaBqsOLfJhGO+G
 8wBzBxNmKlJbi2r2QZXyM9u0ejR1JLWkrbvXreCa/YeKcNH4H3ePJjEAkNdzYNZCAsBN
 sn8/59g6b9XRCbsk6CAAYk4pckSjgDEmGgDmeQQHwYbzJwqR9DCwEjoWT9fJee91cNT1
 CCFA==
X-Forwarded-Encrypted: i=1;
 AL+hErHbCD/fBhXbijOvlpGLWN4+vbZx4U+yExc0jOn7ZATDHbSdBIIW1pc9qaYM4CMR4AUAKtzRano=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9R73RPcYPy0/qnPWTitdgrZTREt5ubIazHYqAxz0TShiWqpr8n
 HOnCox4BYgXHRcUUSZRonBYsiVWHyxmEHkT1cTohRGQRSLNQzLsg9jg7Ed7WjKd79hx4mQGyfoH
 j2ruJCL/Qv34njw0l93vq0nUqhYUMyHPQPiWvy5y5eND+3q8Lb/+dlygMQah9Q1w6UvYdDRk=
X-Gm-Gg: AZFdTZfFqk2oDTL7jrJRCUOdHiZGrSLrmSUXTwMCjkziQ8cdEMG86/xCeHVORfDBFO8
 aeMFn/vIv2JQ6qdDeSa5B/HgxKfyWhFUG+f1hPrU57NgBIf3zYayvbvAgn2R4FVBE0+zzMUDjqu
 RH8KtW1yYev9gHvzk7mQoP8UkADLup2Yt5JcI7EssDwqBymNjr71V7U4+2c0OjKXpbHLNMIw/H7
 OswAKGEekmMpB7PoSc8IADhEraofSEyezdtVNzqBpl1+vMWUUIXS9VG35+62WkomgHWYs0WvKIh
 vr56ANR7xzFKBvCoLrzw1xv8Tpob/6DIILBkMMc20oyXwdB+K4gyuTiGn+goJd3GZYxcetPbJ8W
 Utg6/S6rStqRqn0477S0mPdYgj1v7yuA7eP/JBza+Z13HVIWvxpKGm3PKKnsqIm+G6tBCumcY9Q
 dA
X-Received: by 2002:a05:7022:3a89:b0:1b2:558a:d777 with SMTP id
 a92af1059eb24-1b5567b459emr42851371c88.2.1796298132184; 
 Thu, 03 Dec 2026 03:42:12 -0800 (PST)
X-Received: by 2002:a05:7022:3a89:b0:1b2:558a:d777 with SMTP id
 a92af1059eb24-1b5567b459emr42851290c88.2.1796298130225; 
 Thu, 03 Dec 2026 03:42:10 -0800 (PST)
Received: from hu-mmanikan-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5569bffd2sm94823617c88.0.2026.12.03.03.42.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:42:09 -0800 (PST)
From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
X-Google-Original-From: Manikanta Mylavarapu <mmanikan@qti.qualcomm.com>
To: varadarajan.narayanan@oss.qualcomm.com, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org, trini@konsulko.com,
 jerome.forissier@arm.com, balaji.selvanathan@oss.qualcomm.com,
 aswin.murugan@oss.qualcomm.com, manikanta.mylavarapu@oss.qualcomm.com,
 pranav.vinaytilak@amd.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
Subject: [PATCH RFC 0/2] net: phy: enable QCA8081 support on QCS9100
Date: Thu,  3 Dec 2026 17:11:59 +0530
Message-Id: <20261203114201.1036729-1-mmanikan@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b115595 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8ve02wtRydPjVMKe0LgA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX7m5QjGWcPiNs
 aGQEMvXfrVvb7tbNkKkJNJxZ+IuyIKUSMFAxAl/KLpPVn6tBvmAOZ5zMRoc1KwgQY78aVWk5aUZ
 FYYhgFwG6aYGFY7aXCOe44LDFmMCZ2LFnBIAD34q2VfA+sYEiX/2xK/hFo+RFB64R7I2raDVdM3
 O2YTuufxpm5QtL2y/eK/diDYHF69pHTFOWUR+/1uBXNV/IBy2ioxl1CSeZFC6E4rxVw+rB7ufCr
 IxfzfQcb0aYDnumDDXjphCmj9ECVyi0Wz6DqG1bDbggppiOiMbL0R8jeYvgjhwpdxfbIovSwNdG
 RiqUdNPWvLshm7H/hnY/+sUhIY7KvWTjbwvOFTXlXjVsX3K64UEUgVD5W7XbGmQDDjq48SZSG8y
 pcLlIU0crnZPGK4R+iq03dP0w2mpW5A/nNAHn+/JIcbS38rJYK/gAolaADf9uNUiG75LCOCmsqM
 BotunEh00nJFk4s+sfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX5TlXLRmxhur/
 sEiz33/P3Ik9wDMnvyngRyhC8bZYM8kX/5+wbdDbMWiTm+J6FYqNxs16ocUsAmXvZG3UfEZJrOA
 bQz0dVqb7AMVeYGmLs2HVvrfjS4i1ak=
X-Proofpoint-ORIG-GUID: lhRVS0YLuY_wkX-FaV2JpyA5jp8YCprN
X-Proofpoint-GUID: lhRVS0YLuY_wkX-FaV2JpyA5jp8YCprN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030046
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>

This RFC series adds the remaining changes required for QCA8081 support
on QCS9100/Lemans EVK, including 2.5G PHY support and the required PHY
driver configuration.

Dependencies:
https://lore.kernel.org/u-boot/20261129-qcom-8081-phy-v1-1-949729e8547f@oss.qualcomm.com/

Manikanta Mylavarapu (2):
  net: phy: support 2.5Gbps in phy_set_supported()
  configs: qcom: qcs9100: enable Atheros PHY driver by default

 configs/qcom_qcs9100_defconfig | 1 +
 drivers/net/phy/phy.c          | 3 +++
 2 files changed, 4 insertions(+)


base-commit: 91289298636b274b03fac26bff7bd133aeecf3c5
-- 
2.34.1

