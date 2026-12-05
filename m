Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7239B606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 21:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ap6XleiH;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Aj08Ss2e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 371F36065C;
	Sat,  5 Dec 2026 21:52:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Y0_DUBY9GJt; Sat,  5 Dec 2026 21:51:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C4FC60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796507519;
	b=Hz4W1GvEFMAh/q10JZFRsp49r0yTqTfH4aaeym1y6WgDlhdfPTI+KvPdy4aEpLOY2Je5
	 F0CtLiyU1/IIRBleuVJq4440Q7whco8cIj0WwvSNvagFUFJK3qJqFAGAimPOKXTMMOgC7
	 7d/2HwU67shGBasdJeq7vPAUIWRqlcVK4z9HEjeUaHC7QWr3m3J0JU6Sy4+AtYFq7n21M
	 sA5OW91gUxFcg7b8gpEG8i9rfLZ7UUWouzGpCvNakWpK8qA9vxMeY1Xe5SNVVboDlF6BH
	 CFy5wFS7CnJUqI88LIFH7u59v8uzgIffm0P46yMlRFhOZqdV/VwMJtqBAK2QaRBqFtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796507519;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SOFpg7QGebpmzYPoASuN/7EH0ZfORlPLBAPV4SZ3OXQ=;
	b=a6F2mLEbWd09bfQni/cmkw1AqNVSIBCCmpqjhSJ1/QvYLjWMF44EHT+pUXWlzaEfTUi4
	 a/g2ffwxIbVibYcCtpjXzx8Sg/S40OFaeZu4gNMc2JJx8mBO757vT1jTwjp60vuZpj5Xn
	 bJ/fYf8ecMHib+ZicChZMIWyl77/IUVAeQ/EY9Rw8mwKakSbiTpWFBj13cYu7kcF3FHM8
	 4bZfcwR/mS9ssyxl+VyWSVDYVh5UfGz7WWwelxebI8I4ypjrprYhclRRZ8rrwd3V3vFac
	 /WucJNPPF/SHwJL9J0ldyZfQV+bLJpqVLTtme3a/1P6EqWMi+szmlhdnw/rdYuZuDYw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796507519;
	bh=SOFpg7QGebpmzYPoASuN/7EH0ZfORlPLBAPV4SZ3OXQ=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ap6XleiHJM4hL43jOr9B771r8tyHY5fFPQ9qEeD9YlsHsHIBTTmcT1dk4e8LAhL0Z
	 Z0ZYihxuSGEGasmXo7gMiviz2F+8baRt4bz1UKIWslMOqQCXyfZGfRp6tH+3SJkRdT
	 AUtOSzf3vrMjBgBjumYjqpj1FDuHx+FHGyW4d9cjDuON4OoOXSn22uJ5Y/nOkA5S4E
	 HzRDW3YszF5XWLMzRUbBbCddAgHDJ0cRxfhKvaR7ne+uQbpcPO9Pd/oBG9MzS4Z15g
	 Sn1XVhbfJpIw0ci+0XoJtjfXUM8DAevBtEVqPJOr9q5+zA5I0EKxeAF/g8QSuyecvc
	 JkKHzgmc3mB/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C4FC60640;
	Sat,  5 Dec 2026 21:51:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4690E2BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:51:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2C3D84005F
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:51:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SSTwen_H6q-U for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 21:51:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2CB9740052
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=Aj08Ss2e
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2CB9740052
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 21:51:56 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jhhsP1k2SzKmqf;
 Sat, 05 Dec 2026 22:51:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796507513;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SOFpg7QGebpmzYPoASuN/7EH0ZfORlPLBAPV4SZ3OXQ=;
 b=Aj08Ss2e4ExifE5XAh6g1bwipEbiZloJkc2Vsrfj3WF0g+4w8FmVPKePdQq6T5Yt9oCG0c
 cvs1fnRwgtG1cW1V6507WCxBhFDCgRAS27/B2924v+6TqCw95nPwmpHJsR+aFXQKJBbMUV
 7rEKxlfdRL8Jtq/Sl0DoyPdYDIaPC1rfoNCAtHZoDafxAU0w/7VJ7/+/0S65W/sbzQn0mY
 tV91/RkrAVcALNN/fzqDApo6our5k2xJgnECySX5xScIqqVUKTDhoAsSsz9L431KtVb070
 nkDBG9OALY8AK5G3rppXuBep0M5drYNacvsR+LNkNZs386WRcb8cOSl8OJzTwg==
Message-ID: <2af8dfd6-a5e5-4957-a89e-540adcc12525@mailbox.org>
Date: Sat, 5 Dec 2026 22:50:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v2 5/8] usb: ehci-vf: enable the PHY clock through the
 clock driver
To: Mehmet Fide <mehmet.fide@gmail.com>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261204090515.2230210-1-mehmet.fide@gmail.com>
 <20261204090515.2230210-6-mehmet.fide@gmail.com>
Content-Language: en-US
In-Reply-To: <20261204090515.2230210-6-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: ngezbqtgi8dthmkk6cz6kqiowfe6agsd
X-MBO-RS-ID: 4786a2eb14ced26c25f
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 10:05 AM, Mehmet Fide wrote:

[...]

> @@ -134,7 +107,10 @@ static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
>   	if (ret)
>   		return ret;
>   
> -	usb_power_config(priv);
> +	ret = clk_enable(&priv->phy_clk);

Are these clock disabled somewhere in case of failure ?
