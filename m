Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B40E606A325
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XQg5ngLQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fVPeAfc1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bkneVQU3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E15480F34;
	Wed,  2 Dec 2026 13:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gdJr7zkg9UiT; Wed,  2 Dec 2026 13:30:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 73D6780EBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218217;
	b=MTpxbQUWgJn7PPdsjyMADW1IkJskxAfoZVJ3FhZGRJ+i88XR6w2uFHEaspq2JFF4AIUH
	 7wq/FwkPrPZ8JuJA8NvcRkPxEXRcONTjaVOX8G3s27GdQ6+JrQuVUcdaYn1s1TXOC4xwn
	 Bzodg2CaKl4QRbn3xZxO3U57jOyiweFKQQ8hFx3HilEEV30l0i9qa7mCznXIo7ugqa4D5
	 RGoJ2R3fldyYuFN7C0UwsyuBjLtGTuLgOdns/mQOR/uzmt78ZjVpsNCLmGvRPb/nv84K8
	 VYEqrTQgmqKY9MQ8EnnmsNSFsKEu9Iv9k0EtAJJcDHh0rcCWWUQ+PW6bbw7E3zun0Cg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218217;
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
	bh=E7PIFAgehUk3P1EVSTNzHE31tUkAElZyRXfY20Fg63I=;
	b=f5D9ZvBQdCl/JVd6SQsQ3NIK/EedPao00AuJc4tzRKs8/tkl8ltvtlaUTPzwg0ME4FqZ
	 Tv7cJ6T0FdNO7c4QPtg54aLQ+A/TpKAFL6HDwWisF6Sz3SWnoSjnZbPvYxj6MHEwRa9ZF
	 uOPDwalXGcDjNZq5q+BjOca9PX5LiVe+0P9h5Reo1B7wN7au/5dqThKhOmasQGECv7UkZ
	 l84d1peQdwLr+9cyVP+iI0ZPuIqJsP7msntkzdr3wLmURVuj+mGzqU6OOb016eQoGhJf7
	 0vz+36hxiLYy95c2HhH7nh17c0eFV+yIh3boLbDq9hcFw1WjAwoIMjUQmd3gwrrwLmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fVPeAfc1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bkneVQU3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218217;
	bh=E7PIFAgehUk3P1EVSTNzHE31tUkAElZyRXfY20Fg63I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XQg5ngLQppQgQFqJp/ScrdMU4gh77eog30zaJX7TAu7hFQdamTX3gIDdylAT1eQOR
	 dwmIIaFpZupVFSe9QlIVDp1qG+NqDuN+nhluoBsU4/TRmp8VNyo69rQkGwYd0FbwGg
	 U6zo2V6ivFtXKNdEgUrJpmHXkJ5kD18to4m+3/nz+tHMWd3YRl5vFUHymaa/xlNNIb
	 N4fm2ZEMobtQJBN3eOE1AMlm++bH0F55c0s5CPi8dFAGkKcMRV20y4gL2DwkNlR89N
	 pVAGN6/RW/6O9MHif0ubtGzp0fWWgBllx0XL+9kmUBpQk/HVMjP0ydgL775DLtpjdl
	 wszsLgrHlGQlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73D6780EBA;
	Wed,  2 Dec 2026 13:30:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 39BF2A0F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F2EB80E78
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jm_Jr2coDrtY for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 05:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4589480C84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=fVPeAfc1; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bkneVQU3
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4589480C84
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:31:00 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uIgX3302419
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 05:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 E7PIFAgehUk3P1EVSTNzHE31tUkAElZyRXfY20Fg63I=; b=fVPeAfc1neTrH/nJ
 N0ko/KpI8DWvbakrGD4W5z0agUQiLdZj3MSmzGuDm1858VtS9Zp/wvIdq8J54CTm
 2t+czXu5Mf7ku8QKt3D4szeREZiu4/5/DsNgMSMZv0o4An7M9DOSNB92vAbSzGjZ
 qw73UUp0u/vh7wH0Incm7JTah8JqfolkDjF5GPfBXmSPQqpYnK+AMJWYLjX7klnK
 jPoarVy+cN8+GSzlfVMLvGMcKQmTEQBQJfHIZLCo8Yb/sikbqtSxml9g6qI6lPKl
 dSfwEo0hKNkTEK6Ofjy97W4GgHE1uPt/kyvS9Ayvv+3copLUdidXWGjjqwCqqoDP
 X+imWA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hu93-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:30:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-313c7315becso1185286eec.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 21:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796189459; x=1796794259;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7PIFAgehUk3P1EVSTNzHE31tUkAElZyRXfY20Fg63I=;
 b=bkneVQU3rpbOyKRLSvogpjH2Ddvkd73GwTWJTzuchOrzVjA6PUfu+zcsT6JPyQN/w6
 P13l/4ZkJlDzp1Xqk9kuZM6zvg41enamVZOoX1JJPxpVi7syl7uyRJ67mvWNpFdG+FZ8
 5yjlhl6PuLD5J7YkzYgoeh3g/857snqXUeST9hR4qGOzNi73ak42PNDxPDtklCVRexyE
 uiIo9PAB9wT5hE6qgv66dMQVszzdAsweyMJKbZ8oV+10RtJtjiVwXC0hfCYuBGxOhUlT
 +s2W9kqRZJIa7wItNpwUhmVX1tNrkTbSBOGP21uGYuIItGoNN6OK0i4EVPoVYHA9CGuZ
 3GYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189459; x=1796794259;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E7PIFAgehUk3P1EVSTNzHE31tUkAElZyRXfY20Fg63I=;
 b=xNqBYqXIUTvoLbn18rtgbHIkUQPaFbSVyAQiGs4hozO1DIvtmLr2mf+PipzbKbRoM6
 x/SLDjH8QshW2sJm8XaemjmkT5vsBi7Tz6zBj/36uEwFKaEHWJprZ2a3MKzzTQBRgoI0
 8zPZOhTS0+amhpsi5G4puOx9g6ZtWnRgXyPI1HkJ/cGqv46N6LcywMEqUi7yCd2HB0Bw
 xsPzDf9pZMmreFs15IU/HWbKdMqjNyynD2SKjDhrvJSgR8eUeqT4GrEjOctf0swrIX+l
 hdi5tDQre5SjROp5Fw1YLPiaruJCPIshw0rbnOPHC93gf9OfF7/rPCq54NVh2U1/7yxs
 zVFw==
X-Gm-Message-State: APuU4Z8qT28wcjH+eZU/k3dQP2JowbhiCzsJpFNJKEcPQQJ2vsfwl30t
 fpKMZlsUHKMiBBIqtAYjTQVILPBZyEN/UBdsIOB6GUOyje68pQaQXMOZESdgKKJ/IIzKBjhblGt
 rZsVz0IEH7RlcMJ9cWF0EMD2yW+UFjAotROJ0VuO4YXN68m07teLfzz2gaLC/M2vM+wmYt7k=
X-Gm-Gg: AZFdTZci58Mljhhk1Ihh5kEmGjMZ3wSGyZ/IA1DIOyKvfWBUYcjK/UHRN2KPss4k/JZ
 idPxdcEDIWNn5dmR5IyfYwOfdlH2tcbC7eygcHCwcqiFndnFTaxZW+PKOei54AlexJtwJn60PaI
 98ewL623ZXOrReuZO0jlS6Nd+0d/xzjv3duEM3kNm0Cz6tQBBEnNygU69HGPaHUn4qyiYs0AgXN
 cTkhfoP1IkLOeaZeF3N+puxaoKvboBiJa3X+gX8F9/uY5+tV513h+fF4sj10Yc2TBq1sckN0SF7
 aYm9ggc19YfifnFRtaqUxqfHnMwyV8SsP7Qcm8SqoqpQ3+hmecKRuS2FlZN6NLsg8Ri8Vj0U9My
 qBKc/qq8Tksti/4jIUmGebK7HZCuJLBhAvW7nPrVrK5FQVcMqIRaySWf4pC5lE2+ilZc2DoKkOK
 gCMDjuMi0rBM4=
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id
 5a478bee46e88-3856e74909fmr61097206eec.2.1796189458581; 
 Tue, 01 Dec 2026 21:30:58 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id
 5a478bee46e88-3856e74909fmr61097168eec.2.1796189458038; 
 Tue, 01 Dec 2026 21:30:58 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm126872261eec.26.2026.12.01.21.30.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:30:57 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 05:30:43 +0000
Subject: [PATCH v2 1/5] ufs: check ufshcd_send_command() result in
 ufs_scsi_exec()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v2-1-f46da4733bcb@oss.qualcomm.com>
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
X-Proofpoint-GUID: oGOzd5976JL_qxpukwfF8qg7ePLF1TWg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfXwWPP+EOrjviG
 NeYJiZ+Nz8yOwryTgVdUe2L+nqMLx+yagrkZG9LhdI380d5dQCQGvwpwyzdLK1HJiQwasixxh8T
 ry96fEVdmmADQewwi7AH0gNXeGQxkTw=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fad13 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=txRQ2qCRjttn7zZgXdoA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: oGOzd5976JL_qxpukwfF8qg7ePLF1TWg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfXy9Th/mW8JzsW
 9iv5endTEbNWsPmey2Pzf8MCduSJMJAUJ3KLP9BiuMltpELDx6RhZZjwU8tmaJ6yLGM80RC0bAW
 LDm1rH+PDKsygeNhibAj9C8b5T2iLgdiSWsqFe7eTsrNGXG5LKw6XWSL5tzyH9dACCYV+h7KvqX
 2QxvqKUEV7D6Ye/tLj52VG4sSZHVlqMFiA0qvhSEfyenYGfAHIDjByTqI/Qj9ijfoqZ1eP45qvX
 93/0kYOF5f/NWyxa9MTXoo5q04zd+BUj9DF/3Sgjb0Ijooa7PjZIX07u9Lv8P7TzOERavMEtmmY
 FwAM/OC4obyscS1JMMssVp2Hnbkok63lm38e3xxmZjPZfl/ruyOR8NA5pQAU6x9ebyNfAzmwV7w
 mb1+WAg7HsfuoSR9sPbEorVfLVnqs/D11RLBoPTeGpIO+G+XahM4gvRJz0dX29oVHG6+PxbJTig
 W/WX65OLhDw3WZWDTyg==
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufs_scsi_exec() ignores the return value of ufshcd_send_command() and
goes on to decode the OCS and response UPIU of a command that may
have timed out or hit a controller error. The failure then only
surfaces indirectly, as "Unexpected request response code" or as an
OCS error, and the real cause (-ETIMEDOUT or a fatal error status) is
lost.

Return the error from ufshcd_send_command() directly, as
ufshcd_exec_dev_cmd() already does.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs-uclass.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 2ca4fb2a020..1fb1b4bfae2 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -1679,6 +1679,7 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 	u32 upiu_flags;
 	int ocs, result = 0;
 	u8 scsi_status;
+	int err;
 
 	pccb->status = 0;
 	pccb->sensedatalen = 0;
@@ -1689,7 +1690,9 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 
 	ufshcd_cache_flush(pccb->pdata, pccb->datalen);
 
-	ufshcd_send_command(hba, TASK_TAG);
+	err = ufshcd_send_command(hba, TASK_TAG);
+	if (err)
+		return err;
 
 	ufshcd_cache_invalidate(pccb->pdata, pccb->datalen);
 

-- 
2.53.0

