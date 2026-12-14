Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DCB606A681
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1Fdyqj45;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ve7x3FP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Df3LAXCF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E12F406CB;
	Mon, 14 Dec 2026 17:17:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uppkJY4zHhRn; Mon, 14 Dec 2026 17:17:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8591840583
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268631;
	b=sDHsvCDBfWFQXAioAox9WLQ0zfxf44qTpBagmKFxTESRglDV8oeFqVGumHKLgJzKhgea
	 K4ggUn2RA8OGwKxJY6umfhZvUfhl/gDC89HtILLaq48ZPtgWY83BHlFb3VxfrnNEuKpTa
	 w4He2V7uus9b2/szMgdglJYaFG9cmJReEiDzg5SVFOmh+ZPc9X5l6IYIB83ABAOLcdFk7
	 dht34+lcaNic7Hz1AYkdKEnjt39+thV76fpxgAPFUJ0bn7i/kUmxWnKPig/Sg+Wz3DhEv
	 ld/dUrfns+3bCY9ORDoyfxzWsse/DKhu1iU91M7BfgzKAX5Q6Pr+MvcvvRJOURCvHCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268631;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3xVK7vXLbnifOD+6cWQueCrldheFKaaTTdftRGn2v1E=;
	b=VwmWS+t1CR0Y20qgoQBnTVDgVSGnhcGmdNFpj3kMA9kYgzwJJe2hEfdD1yTjbACzATiO
	 +bi+15K9MoHUtPmOLt17BDXuI714fP3z+fNDJ9cqOfR5uVm4MzylfmFzac5jkdK06YHM3
	 85Nk6/aC194Lvj42PrXt6c85OrXFP5JK8DzFnir3cMxxCjW5l19Wzv4qJMbxiBcviiVk5
	 uegrBUegxKb6eX1ujW81Z1tybWxHFA2Xps9YsyET0DJiUQpTn7Jk6pZo435wmrh5oYfOD
	 YkUQjf5xELNTYRQ6HwHZMe2VaOvU8HmI2vRHMYNL+1HmSUhLIwlMgjP7DEJRyApQDrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268631;
	bh=3xVK7vXLbnifOD+6cWQueCrldheFKaaTTdftRGn2v1E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1Fdyqj45W2epndlhplrOZK9Ux7PDdKIIuwEiDVLkmbRXUVgSGCfVikOQShWFRWrh7
	 ViVTrhs6mi3zBKpO2ZtdKSPL/nObTkeEw/U4Jkmci128wYVIHd2axH7vK7c1UPEuCy
	 88T7TNtroz4i9fwflpdEZCVLpuO8m4wXTVheTDdJIEYYCRpYs2OEcKpH0O8PceXB/W
	 50AAQh4OBjIS7VZy+uicGDXP7A4EVligfrCxoD9O/2QBkk1smi0TUj4RkPac7iddvc
	 jbSvnSfZ9cjVlVRuiD7KZ6CzkGD5U5Fe15+5Uj4QAb0D4VDpePn4+6Trw3T06/Q51s
	 +s7qihEjkMzEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8591840583;
	Mon, 14 Dec 2026 17:17:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DF2A21BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:17:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DCEDD80D4A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:17:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gPq4FTPOaKkR for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:17:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E603780D47
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ve7x3FP8; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Df3LAXCF
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E603780D47
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:17:08 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB7PH2633768
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3xVK7vXLbnifOD+6cWQueCrldheFKaaTTdftRGn2v1E=; b=Ve7x3FP8b8RNqvmC
 +xBk38h7prBEljVUNMl13V/MdApC6HYYlcbtmD3pRDltuJkC0WBtuEfI/2s0qcib
 3A0zk4TzI5alDQPSte3rX5EzVm4rmTnAxdqxjfS65OdNUk3VwmTD+sR4aHYZHUFj
 FenB/mYxTQQI4frpp5JKzVnhM+qGUM3SAzgquXI5PhOn00NnUkbcLX8i9vFDTKRW
 oVWpeWYqzZfByR/s4ptajlz2OOIfHeqYe1EE5avsYbBqCPpxqii4cBJFtDVXXvJd
 qgChp9EoNawGlMGES+uORj9ukz1l4ZD22dW2ItYQyY+mvlw8ZTUs84TIC2QVkX/j
 GHIMVA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9xty-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:17:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f398eed127so45421995ad.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268626; x=1797873426;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3xVK7vXLbnifOD+6cWQueCrldheFKaaTTdftRGn2v1E=;
 b=Df3LAXCFSqx/CWmLVPQlmf+O/5AwYBAJDyGK+IjKeSQkY/sW/zsgwtbBYWGnXb9QOx
 gwhxXyja0W8VtQYvgzZoMdj7zB+AbI2gdEiT9iKq6cgVmTlC9gyKmylOlLQGEqf2lMXB
 NqypemvnAzmgb1utgzG0r/J/AvckLETfQ0uOu+p6tA2/tE4TUX3cpxKO00SDdx2q9pGm
 PtZj4/pCrAxjy1rm7oG0z64KjtSHNA8Dhv8hC1QTNAgXUl9Bq0OtyfZULglIjJBVHUvP
 mWjmrwyWCWP7QRkIrd5TBBxeRfyF4sniOYHlJ13oweffu4WCSKIuKC6xv+dgb+ynotVB
 yckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268626; x=1797873426;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3xVK7vXLbnifOD+6cWQueCrldheFKaaTTdftRGn2v1E=;
 b=fK0P00GDcAU97y6OU4EVx6z8L0ZrH2XY0/HU9Iz88/NkmoV1B0N4E1OiBVc0xAYqpf
 YVsNd9onYsRi6BO3360D2AdvhGIqhRuBU1zAPHthtM0jPf+UVskeOCNjuxi3xy2SgT9d
 IZdLRrsz+43JAsE86zDGrhALNgl3Fu9CkLBnaHfiZMsIJ+iv7QRqr1qLgasvhQRpfHAg
 u+EtlQ0Rj3zMazjxJx3WE4DWYlhbiWB+OJtf6lENwzqAg/V3Asqf7UMHW5S3FyE3MPhz
 6dYxK+CSENYb3gxhIN3hqULNrjUVzpdAS3ERWCq4mQOeeU5UBeF05wc8mGm/MoUQuvF1
 7PiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFwUiQp3eiycFG1XOyhUnYOtKCTsMeB12yhkvCxyPMzygK6u5a8zmf+Bqr0oFwQYR/kzjsz0zc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF0OfWjJUN0aEJwsyCsK/mPgGYLfR8ds/wlL0fQ2WgAu1uTtUEb
 KMAGjXVzjmZ+Jipl7CvhFNBFESlV/7QJG2oFsRwl3R7sQCddjRH5tiiSfXlW7ayw5GVOOZ2+hZd
 UUxAgKLQ7QMrFulpVpa8B9Dm3Dr1TijcSLor5n+jAfcfj/Yi1msmRvK6GDDUl/IXhqcDuNZo=
X-Gm-Gg: AZFdTZem0Xxz6Trq88w7z7f2HlzDdtu89IBB82p/48+xFPkrzBA9EnDUgJClrVAbHxr
 Id+ZYsIg6TwGzdbdNjRWzjrSEZoBVoI37zbOsFIsmtqS6rshc0MvdjWmXZ5REjJAyeIseHCWlub
 Ai+3YJ0YH+IYNj1d2cE0S/tzS8AsHj/f+gtU5qCQzrgmkpmwaUp+JUWBmYaHMO+HR83YoJgdVwW
 sFO6NArUeZco/nym3XoTv6PpHFGa6sY6JtozBqkSnPTyuWlnLUftopYinBfr2GJJa7ov88DnFjj
 ljaYgQL3GBXnxYI70wZdV/GXF5cJbQZfy9gEfkgkOc/w8TCRbF8KxTJxXB5/x3GrSNgwIotA/m3
 ihJgllY8V42W7qof/mgC09AhTiIKZt8ArV66qwWvScGJlfNmGXCAgjwJ4UQA+ThogyDtCjbR2yO
 oikDEol+Yk
X-Received: by 2002:a17:903:41c2:b0:2f0:2547:a302 with SMTP id
 d9443c01a7336-2f4a92b7166mr60858735ad.28.1797268626284; 
 Mon, 14 Dec 2026 09:17:06 -0800 (PST)
X-Received: by 2002:a17:903:41c2:b0:2f0:2547:a302 with SMTP id
 d9443c01a7336-2f4a92b7166mr60858385ad.28.1797268625683; 
 Mon, 14 Dec 2026 09:17:05 -0800 (PST)
Received: from [192.168.0.6] ([183.82.26.192])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4fa9a6f9bsm5605285ad.69.2026.12.14.09.16.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:17:05 -0800 (PST)
Message-ID: <4c7bb95f-45d7-4c2b-9052-04cba141b100@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:46:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/6] fastboot: Add GPT/MBR partition table flashing
 helper functions
To: David Lechner <dlechner@baylibre.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Tom Rini
 <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass
 <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
 <20261115-fb_gpt-v3-3-7ddd7ef832f6@oss.qualcomm.com>
 <179510771079.2216103.15768055986164454694.b4-review@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179510771079.2216103.15768055986164454694.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX4bMvHbhs0x91
 e0+54vEWIVuec1mfwjinTbwIkXM6pYf+ZrS8G6Gj25RbO90C31LpqCFjT8C1lnMrf+XjePytqcO
 Aq3ihyx76n5cEZQkFu3gxp2FziJsklHc48nMonxhgrKQ/hQDlJt7LwDIuW9p8VAmvNQBLxTy+Xw
 wWlVPVfBb1nGYB2bZ7RSm+Rfy4E+X+PTUIbrAGwuhofpECJECn7nrInz4u+0a14yq5/HIXuE91P
 UoATaO74E0I6fWMJF6IUzR3uIei4jEJz8hnE+aebXyBA4vcq0F4z/ucQnzkOEwcktrY9HKLdez+
 ZoRqQvsvfyGpLOTRKSxJE+18l8hIsFW3Z93Wt8iExUzoIdAo6pNOtpCsVXFI5AN1ZOXFuKoSXHn
 I1BPc0X8D10/9TqQQ65xK7LfAcJ6yMeGXnmOfT36dRHbbqZK4y4LDxwb6bwTK3N9VRtBiMLAaZu
 oVSkDcYfp8bC8LARlKw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b202493 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=UbBS40COhCD5w9hEC/+/fQ==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iDlzCTf-YPamvxpXENQA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: _k_lTOOrarvnj95RayVJTvQRPBeqPuhD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX0DQNlTSm9I2K
 4bailWIVZlnldyGd7GG3XuzVHQbKIcClR8mAq0ZecFDKkalLPuzom55DgU50Swaj5DPjmjz55PI
 XWEoCx1CEGqqc+pIXCjj7RUt36q+1rg=
X-Proofpoint-GUID: _k_lTOOrarvnj95RayVJTvQRPBeqPuhD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 11/19/2026 10:31 PM, David Lechner wrote:
>> Move the GPT and MBR flashing code out of fastboot_mmc_flash_write()
>> into fastboot_block_flash_gpt() and fastboot_block_flash_mbr() in
>> fb_block.c, so that the block backend can use it too. fb_block.c is
>> already built for both the MMC and block backends.
>>
>> Both helpers take a block descriptor and share one function for
>> validating the image, writing it and rescanning the partitions. Only
>> the validate and write callbacks differ.
>>
>> Convert fastboot_mmc_flash_write() to the new helpers.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>> Changes in v3:
>> - Pass a block descriptor to the helpers rather than an interface name
>>    and device number. fb_mmc.c keeps using fastboot_mmc_get_dev(), so
>>    the DEV_TYPE_UNKNOWN check is no longer lost
>> - Share one validate/write/rescan function between GPT and MBR
>> - Move the helpers from fb_common.c to fb_block.c, which already
>>    includes <blk.h> and <part.h>, and rename them to match
>> - Drop the interface check from the helpers
>> - Drop the __maybe_unused on fastboot_mmc_get_dev(), no longer needed
>>
>> Changes in v2:
>> - Newly created in v2
>> - Adds fastboot_flash_gpt_partition_table() and
>>    fastboot_flash_mbr_partition_table() helper functions
>> - Update fb_mmc.c to use these functions
>> ---
>>   drivers/fastboot/fb_block.c | 64 +++++++++++++++++++++++++++++++++++++++++++++
>>   drivers/fastboot/fb_mmc.c   | 45 +++++--------------------------
>>   include/fb_block.h          | 26 ++++++++++++++++++
>>   3 files changed, 96 insertions(+), 39 deletions(-)
>>
>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>> index fb0face0429..cf03c600772 100644
>> --- a/drivers/fastboot/fb_block.c
>> +++ b/drivers/fastboot/fb_block.c
>> @@ -315,6 +315,70 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
>>   		fastboot_okay(NULL, response);
>>   }
>>   
>> +#if CONFIG_IS_ENABLED(EFI_PARTITION) || CONFIG_IS_ENABLED(DOS_PARTITION)
>> +/**
>> + * fb_block_flash_part_table() - Validate and write a partition table
>> + *
>> + * @dev_desc: Block device to write to
>> + * @type: Partition table type, used in messages
>> + * @validate: Checks that @buffer holds a valid partition table
>> + * @write: Writes the partition table in @buffer to @dev_desc
>> + * @buffer: Downloaded partition table image
>> + * @response: Pointer to fastboot response buffer
>> + */
>> +static void fb_block_flash_part_table(struct blk_desc *dev_desc,
>> +				      const char *type,
>> +				      int (*validate)(struct blk_desc *, void *),
>> +				      int (*write)(struct blk_desc *, void *),
>> +				      void *buffer, char *response)
>> +{
>> +	printf("%s: updating %s on device %d\n", __func__, type,
>> +	       dev_desc->devnum);
>> +
>> +	if (validate(dev_desc, buffer)) {
>> +		printf("%s: invalid %s - refusing to write to flash\n",
>> +		       __func__, type);
>> +		fastboot_response("FAIL", response, "invalid %s partition",
>> +				  type);
>> +		return;
>> +	}
>> +
>> +	if (write(dev_desc, buffer)) {
>> +		printf("%s: writing %s failed\n", __func__, type);
>> +		fastboot_response("FAIL", response, "writing %s failed", type);
>> +		return;
>> +	}
> There are changes in addition to just moving the code like changing what the
> FAIL messages print. The commit message should mention these changes. Or perhaps
> even better, do the moving in one patch and the changes in a separate patch to
> make it easier to see what actually changed.

Splitting this patch into 1.code move and 2.bringing a common 
fb_block_flash_part_table patches, will make it clear.

Did this refactoring in v4: 
https://lore.kernel.org/u-boot/20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com/

Regards,

Balaji

>
