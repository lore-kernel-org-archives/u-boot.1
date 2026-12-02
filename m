Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1211606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CRKUcg6A;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Lil2KyD/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8281260754;
	Wed,  2 Dec 2026 04:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCKUn26V42AL; Wed,  2 Dec 2026 04:31:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9854C606E1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796185865;
	b=TLhfwcqS54sDdV+uoPjorpAU+4T+lCjpjxKlTCi/stfgfKTaUW3khi02UlPJYqNHPyEB
	 cx+3RkU0sEh3gmqieI7TDFBViV2xQapmVWjA67frmss8XEIpI9NQMVXe17zAToTiS1xvi
	 cUL9qbAFUGue/O47hVmeHj/SSvVh6GQvHs9Ugkgx6klpI0pEIJhAn+Z3WMOvlQjEEsa4H
	 HAxd4K4v41R6oaToXdV3+kDsHkmkb3JwM/aGdRRWfCW4YaCdop68e85N9WlM5Pg9kODo/
	 y0H/vh8yaKnNFbqzyga0O9rMf3xcEocJ5+2J9w97sMl8PL9EI4Dy7t13lp7TiXyTWng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796185865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:References:From:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=210k8Zp8Y+hZUhzJXZBnmmoNqXER710+kywVrXKCUf8=;
	b=dB1KsETCmEC6eVI97drUGrGfApZ5btW7ePenogNdiMXMQdJdHXudznKdXvE6Hea+vJks
	 UOiLTiOJVRplRlH1dPcPdRK1d4FM4I+PxHulgNX94VynVMVkAvxh7eNaDajTOORO0GgdF
	 0tZ+FmFXR8CznYAgkzMKs2spJhkgYjg/o/qyDMP089aJSrCrx5A64RdT4zxRljrIjAaeO
	 DBL0cEfWovLJtHqZqHaT1xk0AIiFceZp+rGcWjdYWn+PT9afQh7tntFNrTYPzeWp7K7jX
	 OA54osl8dzXLp0PfzxWUjiP8p++fsIT7lDaWSOJbvg94jX33mtdYggRSQY3xb+DdX4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b="Lil2KyD/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796185865;
	bh=210k8Zp8Y+hZUhzJXZBnmmoNqXER710+kywVrXKCUf8=;
	h=Date:To:Cc:References:From:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CRKUcg6AD0MiLFrVH5Zzt9qZ8nqRebRybXmB51Ngl1gmJTDvhsS+Li1ZBMv9hCnHI
	 SIT9iw3Nq4vjoc7TuizcgVeDoWyTI93JIlaXGjTDsYaRRqq6urF0Q4Lz4blX/xdnRd
	 6Zpi3mRigtQ4WzWIKe+7jISYRFxErU6OQxDdlktgfgfCCBpP2HdN9Zxe4Wv81zMJvq
	 yCmaRTO0jaMv44GQ0LeKNeR/VKy0pgFaOo7ZQadmEdgC5dpMkGSNlF9EGMPR9F7m1m
	 AArHRQD8qMaeAGCzYzbInDKVescXQMW8XEi9dTfRpjJpmOLUZMqlE8ot6Vb+VJ85KF
	 3/qs1QYJFM31A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9854C606E1;
	Wed,  2 Dec 2026 04:31:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EFB32BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:31:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 00E3B606E1
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:31:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mENozfkd_hVb for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:31:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76DCE606A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=Lil2KyD/
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 76DCE606A6
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:31:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 94B7710E556; Wed, 02 Dec 2026 05:30:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796185856;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=210k8Zp8Y+hZUhzJXZBnmmoNqXER710+kywVrXKCUf8=;
 b=Lil2KyD/M8rdDH7gLWiE5mYg6k4vlpjHiDac2XqcUuhYHQadmBxqnmv1gcauCTAcK9ZiZ+
 aDS7VwfEsLRy+MnDWJc5jR2JNsMtE3uQ7vE8PbX1JcUeEzYRKYfoEJBfCu215xSlcGNRoB
 rn79DxFN4tSSxwJTfIgaaIe45WhjQ3Wz/w1jGlrwMojNJADNDGkbLbFoiibKxqhBNX5MTt
 YQomSQ8IxhxPFKOJEuWhhIVeGOpFk5mRM6RYXLw8AzyhEyMa/6l7pHXbvstEbGeofkKH9n
 QTuEnhKFtp5rj4B+JVnvMY0/W3go+TSbcgL+/gA+3fna0sO43DCEarHuX6QAkw==
Message-ID: <d1a59ba1-8115-a2bb-9be8-b92c521d223a@nabladev.com>
Date: Wed, 2 Dec 2026 05:30:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Content-Language: en-US
To: Tom Rini <trini@konsulko.com>
Cc: U-Boot Mailing List <u-boot@lists.u-boot-project.org>,
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>,
 Michal Simek <michal.simek@amd.com>
References: <2eaf99c4-2a71-ad07-7845-e1c223b7ac9e@nabladev.com>
 <20261201152422.GV3176972@bill-the-cat>
From: Heiko Schocher <hs@nabladev.com>
Subject: Re: Please pull u-boot-i2c
In-Reply-To: <20261201152422.GV3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Tom,

On 01.12.26 16:24, Tom Rini wrote:
> On Tue, Dec 01, 2026 at 05:27:03AM +0100, Heiko Schocher wrote:
>> Hello Tom,
>>
>> please pull from:
>>
>> The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:
>>
>>    Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)
>>
>> are available in the Git repository at:
>>
>>    https://git.u-boot-project.org/u-boot/custodians/hs/u-boot-i2c.git tags/i2c-updates-for-2027.01-rc4
>>
>> for you to fetch changes up to 999866bfa3868925334e97f1f811a5274bf17115:
>>
>>    i2c: designware: report aborted reads and writes (2026-12-01 05:20:53 +0100)
>>
>> ----------------------------------------------------------------
>> i2c updates for 2027.01-rc4
>>
>> - i2c: mux: Inherit bus speed from parent when clock-frequency is missing
>>    from Michal
>>    fixes a mux channel probe silently lowering the upstream bus
>>    speed to the default rate
>>
>> - i2c: designware: report aborted reads and writes from Terry
>>    fixes an aborted write incorrectly returning success
>>
>> ----------------------------------------------------------------
>> Michal Simek (1):
>>        i2c: mux: Inherit bus speed from parent when clock-frequency is missing
>>
>> Terry Zhou (Synaptics) (1):
>>        i2c: designware: report aborted reads and writes
>>
>>   drivers/i2c/designware_i2c.c       | 15 ++++++++++++++-
>>   drivers/i2c/i2c-uclass.c           | 28 +++++++++++++++++++++++-----
>>   drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
>>   3 files changed, 46 insertions(+), 6 deletions(-)
>>
>> To merge into your 'master' branch.
>>
>> Azure build is fine:
>>
>> https://dev.azure.com/hs0298/hs/_build/results?buildId=229&view=results
> 
> BTW, I've updated the gitlab setting for the i2c tree (you should do
> this for your other trees), under Settings -> CICD so that the job
> timeout is 4h, not 2h, so you can use the gitlab pipeline which is
> quicker than Azure.
> 

Oh, thanks! That was one point on my ToDo list to look/ask about
the Pipeline...

Done for u-boot-ubi too, thanks

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
