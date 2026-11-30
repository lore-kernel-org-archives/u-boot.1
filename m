Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAC8606A32D
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xVXISnRz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=bN9WVfFv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D7F1809B0;
	Mon, 30 Nov 2026 06:13:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7SrWaSdeWTnQ; Mon, 30 Nov 2026 06:13:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B750F8089E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019220;
	b=hLX8weOqbMAxn91OxsrOBAwsB+ZJIBGltLt9Ny7hS8kfYxdt40XsFCyRATuzPHHA7I5V
	 QS4104jumEpEs0FDzKnVxSE1IxLUQr7JW8Ns2SaQfq7lYchFMCtz3WBS+J45GxestQBMU
	 exKCNZ9ueuWy/yWZDdpJsfmlddWWvn8luj1BN7weSaj4AVHLKMtvX1+6Ozma9qqYKe1mr
	 SDOOVVV5GDra2RXiddyH+CGjCb5/HPg38QIi8LtcIsRcJv1ySJAyAcufY5k0G6lF2IAQr
	 5KL/G5mmcJp6mVoeTtddAOZc2O5WShDd200ee6W9FaEGOxYe4uvkJZP3KKVVBaUwL6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=robmdKddIgyM2uv378y5ewWHkG4cdke53J47FWZwrqs=;
	b=rQ7fNa3UwWE4RQJ0vV2Tj+QzC0EA4x1A8qCDj56yvCwlagiZG1l3qGBr0VDpQQnThMD3
	 +GCUFQiNGX/a4BhMF1ods8yyl4TfbPwB9DOS7lxe6ClumvqXBItS4LlcECdKePVfG17yX
	 tozmVZm1HZa1c0HTrokgI22aZcCoX2MSW64JPhWlph7m4pyHi8jPuYqXeLY91gv0cH/qF
	 Ww/sXoU/3BsCz5u4mgdQaZCQp/G9S6NNqodLHqV6YtViwJMwjiBnPolR+Ta/2qQsJOzoB
	 +8vp+OUplUP5FmMJ+wV4p03ETCxfGTeJqoBzsLmVqFic7tnKyO/TG/ddDS0GkkbQPiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019220;
	bh=robmdKddIgyM2uv378y5ewWHkG4cdke53J47FWZwrqs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xVXISnRzT1PwjmzfenloterhA9E87JXecksXPLlmsyNclmJlD3QcmLPTEO9/w030q
	 Wk3MnqWHGZQ2KYEwJnpiuaq26SgY3paPCqYnWkNQqAFY+RTXtL9k0y8r2fP1J7s4FJ
	 /QT+Dv3NECZk1HM5a14fSqMuwGa4bCFyL1i5akM8H0SqA9whG1I4uLUvrfk4pXdUDW
	 cxXzKGG+dPW8D1C7Lo/ei1SyYuWaPITNyEuv+LfN4lFfWOAwcxCrkhTQ5fJnPyJQ+s
	 NlDrO5RBmBtmrQghzzE21MFo5lZXSnKVkf8tS7XC4J9/FAZz4MiPS2o+Lg94XRUHTM
	 loRtIsxcdtEiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B750F8089E;
	Mon, 30 Nov 2026 06:13:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B6D04D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A86A840099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qd-2IdKHiFZR for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:13:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E32B640098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.16;
 helo=sender-op-o16.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=bN9WVfFv
Received: from sender-op-o16.zoho.eu (sender-op-o16.zoho.eu [136.143.169.16])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E32B640098
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:36 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=bN9WVfFv+WweIl8bXZN0TsnrkNlYS4i3mam3eCOReCJXck+e7C7ED/8KB6psSGZkXcmjhOedp8xFd5T+w96NtaSr8kDzo7ezeSRXHvYFYNYc6QohpLeDQXrt2ffRL6f93qJgEAA2rWNtJUI4ew6Yv9sg2MAc7lr/Fz4hlYwyNww=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=robmdKddIgyM2uv378y5ewWHkG4cdke53J47FWZwrqs=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796019206017771.0083462505418;
 Mon, 30 Nov 2026 07:13:26 +0100 (CET)
Date: Mon, 30 Nov 2026 08:13:24 +0200
From: Igor Velkov <iav@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH] arm: dts: meson-sm1-odroid-hc4: power-cycle the SD card
 at init
Message-ID: <20261130-ping-hc4-sd-power-cycle-1@iav.lv>
In-Reply-To: <20261013-b4-hc4-sd-power-cycle-v1-1-cde760a256a5@iav.lv>
References: <20261013-b4-hc4-sd-power-cycle-v1-1-cde760a256a5@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping on this one. Is anything needed from my side?

--
Igor Velkov <iav@iav.lv>
