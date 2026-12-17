Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAD2606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DYQTb6mM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLfr6BNa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADD6060ED7;
	Thu, 17 Dec 2026 08:19:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DHLLI19dQ8nP; Thu, 17 Dec 2026 08:19:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0020760B5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495544;
	b=tDUKLroXZxv3YixdlSulW0hqkwOEiVyuEwLjDxLMLvst441IgihoBj+wX8sc9oVpLyVd
	 6GjPWoBQHlEqbHiRXK9avBCnkTSvhFJRVQ4ePwcb/YPIbcercnhpqQmHL4Et4w1SMBYqP
	 mXCV8kXP/WD/HFxK+GXZRrN9+z8Yqe1O914mZm5P3nZzPuve92Py08p5PIda0bfi9p+yz
	 JgnnhezLrSWJcblH4exXAt9bu9I9f88ndnXmyTMMq+gwQemLeGE4hgrAwvJqeEW8aggYB
	 p48t9hp6ub0/irtr/HPFKepD8DTvaLsc1urUn5AqVq+pjn1cfnAOcZsK5WAdnB30DBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495544;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z3PckKbAdavqvXiCe0UJNfNXtZR/4mGMiyYkEBUEpOM=;
	b=LfadGcXYOmYlGJg8YRXU4UlLp/Qs70FEEbg24AxjJamqV4iJBZifnZrTbyoYkyhi5Gsv
	 xRbcEbRws9Mqd05pzmGBPD+ecIgxR0/pIYZoKrtopma1XFbJYccIRd+JsVHc2cMdsPjy3
	 5QMBNJqziHzuODiOGqvQ+1lwkO5bdXoSYla5Fhrs/DGr/CMPt36ExmP3PPyXTFB+YsqAH
	 NrhGy/fUH4am7V6p8UIvuQa14J28NXwfQuLf6q2oo2el4a7eOR/UU40TACDcSV0c0Few7
	 1CyqTdZKF/R8b1mKFKGhhY5xXh8rT1SD0bTfiHJSbCgudQgabY7Yb4GX+gxmn1w45/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495544;
	bh=z3PckKbAdavqvXiCe0UJNfNXtZR/4mGMiyYkEBUEpOM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DYQTb6mMc6DOWXTstIFGEMj1L2j5dPoUP751Jn+V87tyDWRLXQDXE+SPd9t22dnpA
	 5/CZJB/oGNxIQgUV4sQ5w3ZMSbjSzDoirFeCc636jaoV/1BU3kEHFS3ZACKAdldYmJ
	 Y9zhJ4k+Nz8bNdcWA8oo6uC/3Qw9W2KVYTHGNj4M1X/L1ZJhuPFiogeqAsczE77gI/
	 6Cekp5YyWHv01f8035o1t9NSDbc+PQ4S0VL1QD/TBjsZ7v0HZolAGevY5//COX4tEm
	 Obtp5ukSQjsvn2IQI2gBxI/HUXLDNX8NWZQauyTNbOvdIFogwq8DqKEMoMgBcNb9Y8
	 1bUTqVGpRQJhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0020760B5D;
	Thu, 17 Dec 2026 08:19:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E382B111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C95A840DFA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2nCWk2REF71G for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24C3140B97
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kLfr6BNa
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 24C3140B97
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE81D61FC4;
 Thu, 17 Dec 2026 08:18:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20201F01564;
 Thu, 17 Dec 2026 08:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495537;
 bh=z3PckKbAdavqvXiCe0UJNfNXtZR/4mGMiyYkEBUEpOM=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=kLfr6BNaSB8/5eSv1SGT3AggYfYoWDG1DIbACG8/tncusQ4yzhbw7jkJE9CkBX+sr
 UGzHX+UR4pIlqJqqIJKSBAcxHfFn8V+iW9b2WKN00XUKUaqF1Fd1cA2j9rP+o669nf
 ieU5rkNrqwuurfVBJuYsOwlKXXb93bdMEA/LEmHp0W7uc5HF6ieF0ONPAdlsNg+u8X
 uV7egA6BTWdbzxVMA7q6hi1/Uw00QHV4DuJsZ+9+I1JCBmQL2hjg/E5dCdHNjIenL5
 +tdIB+7qQ7OFwaGsuOzPSRdAzqaLSwAqfmhwFDw81JFj7Wqp1HCJMkxkY7aE4WljC2
 +sojHM0h9ZmFA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/6] configs: qcom_defconfig: enable SM8750 SoC drivers
From: Sumit Garg <sumit.garg@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>
In-Reply-To: <20261206-qcom-sm8750-support-v1-6-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
 <20261206-qcom-sm8750-support-v1-6-097c8842f1c5@gmail.com>
Date: Thu, 17 Dec 2026 13:48:39 +0530
Message-Id: <179749551948.26825.15299292104885570543.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=371;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=g0RPxupSAQklq3Ne8UZaVHCsgAD8+j6/R9KU6Ws5cn8=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZz3uqZsxy7HP7fv5xYv0Mu/s/3v96961O334mFfsS
 MjYqK2ytKOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm0vaQkWFrZ7JSU95kO94l
 /5/+2eb358eaR/s+3E01Zks0S72/ZdEnRoaJItJPNj5c+PD+C+npzXt2BTya2Or0ZX76hd3P5N/
 mF4lyAAA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable the SM8750 clock, M31 eUSB2 PHY, and RPMh interconnect drivers in
> the generic Qualcomm defconfig (PINCTRL_QCOM_SM8750 is enabled
> automatically via PINCTRL_QCOM_GENERIC).
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
