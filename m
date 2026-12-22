Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB65606A333
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 03:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Cbm/fCh8;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=jvRpzEaB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA42E6072A;
	Tue, 22 Dec 2026 03:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9uBtTHAzxSVE; Tue, 22 Dec 2026 03:13:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0EA8F60786
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797909217;
	b=dKSyC7DYyGXel619yl81ogqtKwzNkyQoZLK9K638ozfGtDiYb6KG+9wMRwXyOE8vxj0t
	 hxkjp/ykF1n4Buu889xB5Pb0A5YHfdRA1jmhNkUq5K4rEW40eMEnc3uezSGOZhauwENQX
	 vqfm1Me3aXOHFnHFflvtHkjUSpbOUmoiESFdDZ0lVsJUWnhs8dEXm99Bvfg4OdzACzz3d
	 qQtTNObIEaSAj+ZDuxYLAtF1UhM4yFgcXDHFrmOWSLQkER4K4bwp+JS6m5lkE/qFUi1Ea
	 Sz9m8mSswdq+zDz87yPw6W/2VzjjFATfbTWw7SV3wObW4wwetkZc5VqGOY3RZIB1x3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797909217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=S2brmeNG8JxCLqLtfS0HcK5Q+GDaqiRALdRJGsRuelM=;
	b=PvDSH/hN3gyTzfhS0dhgUzl30iSA2Oyt1FNEYzz7hweRBlhLr0PiMkYBjM7YRl1WqyVj
	 ABacR/vDgSkAKkkIQqH8Lf57EW9pYvKe3zTa4kaVzMyTdULT42gCQ2kH4p64T4kODKR67
	 P2O1WsM+Ih+rgSruCSbctudGCcZ5F7OitWciu/8SXb4pNSb4WYrJcM1RE7cOF8g3uvolG
	 +0i3TU6XfOoHmtFSxV8MDRMvkaZPsFXYvnG6V+ilKA4rHXdAcdFNTqXgy+W0pAqJDeAez
	 C/7Db/mRFGiwHKy7vYpbd2oc/JKV+KnRdiPi838hny0A669vTmbhWXcz0EV3fpxRieQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=jvRpzEaB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797909217;
	bh=S2brmeNG8JxCLqLtfS0HcK5Q+GDaqiRALdRJGsRuelM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cbm/fCh8YEn9XEtSeF2daWzKtomrtdk0fEjK3jO7ybEPJDlFXzo+htWvYXi+MUMWk
	 BmsrsblJis8dq1ZbWaATGIcMdTvE5lqiskoJyWuwMnaY34NPHaGWLj1dCxOfL5TII0
	 N8JFRIdT220ChKGyZKT9waGLY+Ibieat3GZzilkOPh2j3GZreOnjXn8s4/1ycATajT
	 WHoLouCx8nN6wcWrcA4k09Dw1wkoFq7RgdkC3qkJvt3OtekRVy3eYK1xSLIb32qhLZ
	 PoSLEdyuAlfq67E0lDhu+Z14wtAIly+XbKklKKdI1QsUHajXjL1X6gJ0Nx0K4B3Pdz
	 124g+Y6POW7eA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0EA8F60786;
	Tue, 22 Dec 2026 03:13:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35F9AEC9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 162AC6079D
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:13:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OaQfz49I9Sxx for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 03:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4F226072A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=jvRpzEaB
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A4F226072A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:13:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7A40E111A61; Tue, 22 Dec 2026 04:13:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797909209;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=S2brmeNG8JxCLqLtfS0HcK5Q+GDaqiRALdRJGsRuelM=;
 b=jvRpzEaBM0QDLj2zcwkB5nkzKiztadCo4FzdfoCzRekEh/nNJevPPMn8fBdWTzqNGhAdZn
 BIEnHKmDywhEWQrXG98XfGvk7pQhVlJp39vTgQWFX3gdSV3P2C5p6KHfdmWiom903pe27D
 Cg1gGI7l36qVEJuEE1j61n2Vlgs3FZqcpwVWFhQjmUdrUdjCMmChAqjTWeup9yOuGTKptj
 k9EgXi2tynM352A8H+iYbHqaPCkTLX0iWSXfBK21SBBx+ZBQW9jvknJbXECOlXr5NbkJDO
 ZrzsKhXtA4FQK4RP+tfTOuXmhrt5djtbH2yg/Wz/YctB5SUUWzoJwfNFbHO2AA==
Message-ID: <58ae4078-841c-4839-b18b-a5532e6e70de@nabladev.com>
Date: Tue, 22 Dec 2026 02:11:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] power: Implement a simple smb347 to enable vbus on USB
To: Lukas Timmermann <linux@timmermann.space>,
 Lukas Timmermann <foss@timmermann.space>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>,
 Joy Zou <joy.zou@nxp.com>, Ye Li <ye.li@nxp.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>
References: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
 <ba994db4-480e-4a62-97c4-bddc8639db91@nabladev.com>
 <ayl8-EzBd4eSqCww@archstation>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <ayl8-EzBd4eSqCww@archstation>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 1:32 AM, Lukas Timmermann wrote:

[...]

>>> +static int smb347_reg_probe(struct udevice *dev)
>>> +{
>>> +	struct dm_regulator_uclass_plat *uc_pdata = dev_get_uclass_plat(dev);
>>> +
>>> +	uc_pdata->type = REGULATOR_TYPE_OTHER;
>>
>> What does this do ?
>>
> This mirrors what I've seen in tps65090. None of the other regulator
> types fit my specific function here. With my specific board, the
> regulator is set to min = max = 5V but is switchable in contrast to a
> fixed regulator.
> I'm not sure, what this type actually changes and we could remove it if
> you think it should be omitted.

This looks a lot like REGULATOR_TYPE_GPIO , a one bit on/off switch for 
this regulator ?
