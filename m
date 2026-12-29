Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C27606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HbeoU6fs;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=O3DDYA1z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0797404C8;
	Tue, 29 Dec 2026 17:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bcgOQuC2vi_K; Tue, 29 Dec 2026 17:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BA57340486
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798563758;
	b=nrFOfSCwm93iM7HyT9vyBEQx6ZyHfJLSDU9cgMz31F5UyP5Ko6cYxoepNMcuBEY1vktQ
	 dck8OYs6QTiUMuoLVaSsTnkr3O5FqgqYhbAcuWSxeyXC70qJaiKyZIZBxPN01cBho/oV2
	 37l0J1rQbNyXy1I85aNVrJw4FnFcpmkIsdKr16Oib2G+9AeYYE5sajKmedS7BFgK9SbW9
	 i2aaYWD6uogGjyPRqbAHsBbovCrUBo5oWwM2bOGwAnMVRl96Q52LdAITKwfYo7KsLUucS
	 iLjNoxt+8U966aXG5aYl4xpIxW7BNzOnPbQfP2OgfXYSlh6qh8FeOIr2n9Y/vB63R4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798563758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PYw3822jvdgKBBeHc5MesavD3Dz3lg5pCCWGKH1+SNE=;
	b=YR8fxdFKuj+VHR/TG12eiZnDU8oJyhQ5h55DQzM2gmNcI0PQ0NJGKuA2mknMkgk2FI/7
	 CZg24jhrGqQX/xOZs9s8vAmvvieSJL8Fq1SJ/RN7sTLeaOTFB2xnQGnM7B+ruzwwXcx7f
	 rjH1RKR6uTuAhGwCxv2rX+0VDDAavJAHd1Bg6WLH9pHWm57z2s8eHj2xjYco9kYHonc4/
	 zGWx20NVRasdxcEHYOD0bAMb5c/nFQAhseWeZoYfUUTu8fxkCPZmzixmrCx/zA8pF4gWS
	 KrIDU6MNq4oPjbYwgB/AU5GsT7bCABAuc0VrJqaS8Fegb3FwChLyJgsfu/Uq9f6mKTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798563758;
	bh=PYw3822jvdgKBBeHc5MesavD3Dz3lg5pCCWGKH1+SNE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HbeoU6fsefLerMXCUatP5xg9Zkd/wTpgFIhDXzFPC2zNI+ibzaeucWfzR7M+gwQd2
	 ZMuCqFAyRqg0CYJDNo0+UN1fOTC9ua+X7pvWTuEwM9RqR7v/nGSdqpt9WO29tsL63U
	 em5o9tJZ3cDJ/NQZrzKYmE2auyCaIsjnmquWGEwCQ3vnp1ewFdvDOaye44TpjIaAd7
	 BAGrSS9+SE4WdMAmKrYDFURGNypwiqdAsl6ud8NcDidnTQT+eZJi6xXDOdUO0QUYO1
	 aEIr8ZVpv9Or4tbbev8MsRicqot6Sa23ybF8sdJyah/cG8IQts+UG2rL8QHvmFJzbI
	 /WNNp4568qsUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA57340486;
	Tue, 29 Dec 2026 17:02:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 17CBB2A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:02:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F273860743
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FgneXlNsiVYu for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 15A9B606EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=O3DDYA1z
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15A9B606EA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:02:35 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jzKJR6CR2z8tYN;
 Tue, 29 Dec 2026 18:02:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798563751;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PYw3822jvdgKBBeHc5MesavD3Dz3lg5pCCWGKH1+SNE=;
 b=O3DDYA1zj+8pdzi2G6Tl6IHOr9am8nIxvywbQ89BQJxxReBUrmV54E6T78eXyhVcxeK6xO
 UNIDr/tthKwcKFTK+AB6oIV4iOV5z2LYCzNnLvv/3eGhO+JC27bRvlvEpeSBlcLrIhgxHP
 Kg5hWL0x0QyKQSNpWQGO6jsVrfWURXyvBfmFXN/wGVsp6j6Ae8aH0T7DBwA8IAIYQDTJwv
 s6rJekEjZWTvQHHJeOmlP7UquZiglzAZqHx9ueFIiKv+sszIv7flj/I8G6qsTb57laaFH7
 qoBLrSITXZ3ZTyYeudiohF/Ofvg6A3RE1HjCb3+Wu61EAf6oPDjY8TUFtVYOKw==
Message-ID: <a160a7a3-6cad-4481-8b12-03e97991e60b@mailbox.org>
Date: Tue, 29 Dec 2026 16:24:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: storage: support USB drives above 2 TiB
To: Shi Liang <dolphine1209@gmail.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
References: <20261218213713.3818680-1-dolphine1209@gmail.com>
 <d89b4fc1-29a0-4998-84ee-7c74d73b8900@mailbox.org>
 <CAJDWMwQBRR1WMu76Z8-Y+JOnyJc6_QWJSZp7tgUtVqNeU7-f4Q@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CAJDWMwQBRR1WMu76Z8-Y+JOnyJc6_QWJSZp7tgUtVqNeU7-f4Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 6bw4oethwrcsks5jt94gci43jpbu9u54
X-MBO-RS-ID: 9bfec70af2c68043c82
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USB_DRIVES,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 5:18 AM, Shi Liang wrote:
> Hi Marek,
> 
> My original implementation followed the existing convention in
> drivers/scsi/scsi.c, drivers/ata/ahci.c and drivers/block/ide.c,
> and was intended to avoid increasing the binary size on boards
> without 64-bit LBA support.
> 
> However, I agree that the USB storage implementation can be
> independent of CONFIG_SYS_64BIT_LBA. The capacity validation already
> ensures that capacities exceeding the range of lbaint_t are rejected
> rather than silently truncated.
> 
> I have removed the CONFIG_SYS_64BIT_LBA guards and tested both
> configurations.
> 
> Removing the guards increases u-boot.bin by 624 bytes on
> qemu_arm_defconfig with CONFIG_SYS_64BIT_LBA disabled. With
> CONFIG_SYS_64BIT_LBA enabled on qemu_arm64_defconfig, the resulting
> binaries are identical.
> 
> I'll send v2 shortly.
What you can do, in case a board overflows or some such thing, is use if 
(IS_ENABLED()) or if (CONFIG_IS_ENABLED()) macro. Then the compiler can 
still validate the code and provide code coverage, but discard the code 
if the Kconfig option is not enabled.
