Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E300606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B5cC+FVr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIM9aVzw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68154406BB;
	Fri,  1 Jan 2027 01:46:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fh8-euIc4Zko; Fri,  1 Jan 2027 01:46:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA66E4069C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767991;
	b=WxFqqgsKw4j45AbfcLZ3CBI199RqMhewl97NqNi+xUKXrqCEoKC7MVc2VkGUsuyX9p4w
	 CNqEaGaw4paR9ej8yRk216IUsfbFovqApNRkqVNTFbzWhV9FlnFvZET/AbBhSj835WGGG
	 amX35ed93a8Hv1mGwiuHumG3rigu7WQKIZBvoMOMtJXPqiWJ885iNrBE+vuv6Mv78r/5X
	 dyCsOTsxao/o1NDOVtp+HctlX3+pYwvNq+qEUJHZwrTXryJPZrsWHXvkUAPRQ1WsqUVjp
	 21Q+mXc+g5N4UFI10VwqtBb7ALxSsX4zjEUtpoch7vuCdGqaRfd7EW2W9VS8vqQS1Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=82Om20LZbRLRMl0ESby4zHtzzJ0sMnGc4k+NdtgvivA=;
	b=h0R+eUDi05FwQilGPWI15SZwy4zextPkXHjnpPVVwVRLLR21Nm7AyWmG/nZEFxgKM6nL
	 EwHfDCj5W/X98/+fomyZ/A+BaHt7/5YDYkAIds70018jhjc7DNC5AY8J+gPo8tHi9IeIN
	 PZuZW8SnZmqTC0sgUpDWL9uIbA+RlsK3s9qI6CNeKxmhMw0NnrLsBIBV6WkGWloFx0A94
	 g9DqhHO4XP+lQyJm48jxsmRI6uFOuCbJDAzRr7gJ3R52awi3jL3WNpHkj6xM3YJVfYWlN
	 if8NxaTxFicA12fO857710dP75VXqO0enAHkGqiK89Og09rZldH0UdjWZc7DCOS6SiQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767991;
	bh=82Om20LZbRLRMl0ESby4zHtzzJ0sMnGc4k+NdtgvivA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=B5cC+FVrrhMQ3SsJjPw8W6RK86X3c1GC+2AD8MEOOo3c2T0xxzNQoCechPQMr4F55
	 ZkGXAhx1hi5VzYFn7kl9TD3Jbpm70cJFQMDvbiv/In5GeO3ycM47AETOrZ0q1ZRnX7
	 78imr0ynYqklh0BaAHJdY5B393bf8tommye+FA0T12aG20p1LqYfzwb7wFiHFQx5sk
	 Z/EoRcmGj/OBwOolgfa2p0YJzFgafV5mMenh4cN17+rM+tCGB/7OSYwT3ZykWfs/C+
	 XY4bcUWWswV2pPyHv4wmUvoOj6+7UutCA0phEyPwdz2HsmSe5VsGqgHS6d6dzQZJP1
	 zionh9jK76F8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA66E4069C;
	Fri,  1 Jan 2027 01:46:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FC32106
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 15C5E80BB4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WlFgHn3GrfnB for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 916B680899
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ZIM9aVzw
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 916B680899
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B0A5F44770;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2053E1F000D0;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744995;
 bh=82Om20LZbRLRMl0ESby4zHtzzJ0sMnGc4k+NdtgvivA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZIM9aVzwIvprI/oLFG25fmL5DXmi2wcqSSlHQpLsL6QRoKS/Jl8hTWDSHN0rJwwFc
 WttTRD3lKuVhzGH+GmwDBn/JjrIicuWee2TXmtXntVZKhQjb5Yn946Fz1CgxVJt1yw
 rNNSeSHoQ17ede1irf+oGyodv0jp+i+bfonV46WH3Av5z6AxRPuX7/eATsJkQsc82l
 6ftQztYwpdrpp9BgvNCvovv2WN91WTfsoC04cOd67dOKl1TTIjEa3c0oxAzizVyZ2B
 wNO97lMhSpAN0IVPkMmBp8PsFIUnIObzc6iSbUx/4Lrmo1Ypy2+e0p5fbt6/CN4CkY
 wuuyOoxZs4R+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A828854EAE;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:18 +0100
Subject: [PATCH v3 13/14] configs: pinephone-pro-rk3399: enable the pause
 command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-13-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=722;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=FxX1MHUDiLSEN0o6+eoHFDQArMzrcU0JoXRgfLEVqSU=;
 b=VeRZ2OIaR/y0qZGtVGJOuaiUDy82lJhBCjH64smRmPNo8jb8kY1l0eVGb8q7vKc3curASpL5q
 C+P8fIvGw0iCb4YEkhU9EPqJgXbFwAOjJyR7FMRrsj+fnkOr52INgTi
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Enable the pause command, so that the output of a diagnostic can be read
on the screen when there is no serial console.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index 880c8ac07eb..54f155abefd 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -39,6 +39,7 @@ CONFIG_CMD_USB=y
 CONFIG_CMD_USB_MASS_STORAGE=y
 # CONFIG_CMD_SETEXPR is not set
 CONFIG_CMD_TIME=y
+CONFIG_CMD_PAUSE=y
 CONFIG_CMD_PMIC=y
 CONFIG_CMD_REGULATOR=y
 CONFIG_SPL_OF_CONTROL=y

-- 
2.56.1


