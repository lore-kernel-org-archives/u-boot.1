Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A90606A339
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Oukk8110;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uImLQNTj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8302460BB2;
	Thu, 17 Dec 2026 08:56:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dl7lAJ_3zdGj; Thu, 17 Dec 2026 08:56:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B699660B5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497786;
	b=Qzv8sFGt6LFiOsQkoEEQLQsKqgPl0dWrIXzIgw8Im8bImfde+8iEFwZRR5O+dVXED0iY
	 /L4woYliE0VmeqQLwwdg5Ec4Kdm7KW3mIRrszIwdDJBC2ktSZ1JThl8R3nergCiGuqzzY
	 H4bawWAvcfijn/RC+eNJDmLMTFroZ+nK/KDJbkbH+YCcLomUi63mKCwBjZdIwPxoc8gre
	 KXMddTuAOGKXd/yx9SHvr5zsRMzqS/Ia7l08HIXdpEAomtNTh+/TrskJLZ4ljInYwzFNA
	 1Hjz39cfrJ+R9Kb0jBfbTqYBuYLnLg+DW+7shN0x5D29rqkropoSATvDZ+wMSPPmbyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=v6/kTwyMFInN92WMEq3GuidSzl8dvgb7tooy2pMlyek=;
	b=KWuj9gSKfRMPgyNeLSW4XWRvNxdOB9QOethJYTxE7bH8gOhW121ISu5hvref8dm4suNb
	 pWKGXq4Qx1wsYlRo/Y3uLw2uGfsU2y/n3jptWKvnXvQRu66UfioQnL5Y/3X25zppGZcIF
	 qTdd9TTayTHIJbGI3RMjZZKVSdSU1JkD3PRYg6Ee9c46Ojp85vbE3zJGcs2pdxyQId98u
	 0f0btUYwNouxgHGvYaKg3n7HUavchHZDg7HlFoEWkcTyqsnTGsSI4TesUqHbNjw1NMp4+
	 58+vz/PT3rbW7WaqQiObPRsEJrebgyoHhuiu16uYtqkvmGaoHFBVo9ZmYw5I+8+uycA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497786;
	bh=v6/kTwyMFInN92WMEq3GuidSzl8dvgb7tooy2pMlyek=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Oukk8110HTZ3pHnxZsKUZ871XnJ0xGaWf6p/KFY+XZ1mw4MXS4dTSugQwR30Mlktw
	 VaB7IeiGDNfQoC8+e7TujWcb7JRkcv4awN0C6vnvnLdTTCupxyb1yEMxcNsRnec0b5
	 4ZAs7CpTqbfsTT82QZglDPjYxxEIWp6dfh1JHAUG1kFsJhnvDVLUI/jDtAjHd1/Zyh
	 uLQ2psYbT1/VhU0es5hlJ7sDyi1rbH9gr8HKe9f0NvoV2VMB9OKimpxEvCgiiVM3TN
	 tyc+jBc3nd+BPZQIsqefR7d/i+pPhTPoiHv1vP8/X0gQsdIRcKXpbcWDs92Z3MhTzg
	 SCaJ12aR9o/Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B699660B5D;
	Thu, 17 Dec 2026 08:56:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 25B54105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:56:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 172C440EF4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dzCa_dKOs81 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:56:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F120F40C7C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=uImLQNTj
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F120F40C7C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:56:23 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so156204f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797497781; x=1798102581;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v6/kTwyMFInN92WMEq3GuidSzl8dvgb7tooy2pMlyek=;
 b=uImLQNTjU8p0SH5HpM5tM7ndXh23jVF0EiiKtplfDT3ZWJh5QfnF9YKg9edj0JUYcM
 /aBrkko/pHIsj2y/9F8MRXAOwNwlg7WtmbjPg8oA7aGk6SW/+QKDTk0JAw5zKd+9Qr8u
 hcKVJq/QI97P9RqJqPu12EGiw2lfPbF2lnK0TqQ8ly9wEm6qyp3JdibwXr+HJeXLPWeY
 sJ1n5zhCPsWqw/pGfnBaTnqIsd0poKDg94f7zsxOCMk5oAiAn837ezhgNzHKcKbWeefO
 Yk+Ceyh66fjFdQ2e5Xx+xUATtF4I3TJWaC35yqn34+48nR8mYh2lPvW8wvXR/MmbLGMs
 YL8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797497781; x=1798102581;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=v6/kTwyMFInN92WMEq3GuidSzl8dvgb7tooy2pMlyek=;
 b=GXGPEcxS8dov9S8K+UW5LIFcxRlyDr8Q2w0dvY7dOruQ5QwD+oizk6+OAlhMzpIsl9
 1Xz8eWk+1AMe8crm949+Q2pK4cxnYIrdFaJ1YbywWmYBKZxrArgUSszeoSOKqrbZzcRs
 1gDYwP1KHoutfzj2hFhWgziBRs7cXNLyAFDW+AJNnDc9onuX7H23H062jtKS2DPVkIYo
 G3K7ycaTX/Kcdfak638iLO94BFllLzD2z0LH32W0K+tGapIYzJ8ow30QeVRUEmGRCf+R
 eLMsNiqT1HnBEwrqTTSxAVVvDMmg9zdvPKlWnV85lsmeO78qcnUy8cYSko3l9pLpdfzq
 bKZA==
X-Gm-Message-State: AB4q+uHk6fdl0D4MP6NK7zdMjNF6zfFCvQrt6EEDweZ14rYcde2K9Ytz
 deP3UpNeXe2pF4vhkZFk9i4uyJKHTjaYWtb81L0Q4htANSadWNArF47PeOrz0jx4BAs=
X-Gm-Gg: AZFdTZftJ+m31kqBm/6cgcrJpWfqQ8TNaL80w7DzNB/XBrL9f6dSdtoiKbW0OUSK6fg
 FpYxTppzc2XFtA9Zz9+bWqGOwPj1bHbgSpWvJwIGFxRmFKYefzVuvYyTlprU8VZfXD2/+La45rc
 Z+gItovWw++qCW/4XGHMLvI3exDggPrHOOdvGdbHl/2bDnTb9yRCAFN82XXSgnmCtkxAaeJwq9n
 HFdjBzeGmjd0qABau85NtmcPmXX0LWq3diRBAJ28Q8MZbocbEVgbXRD7TnSn0J+jHbg+P+tIqOk
 6yoBIAPyJz+SwEPPYa3fh+irbV+/naqngONSkbmc4dFnTMOP2BvizFXXZQOq2Nn4SMheTqBj3MQ
 gEWCoKyqVtuJLHOFASa5vsthp2EAKDnc1FIilSlscZqbNSbvecFXsCQZJxI0to5ZdliH5esJeam
 cHcT0P2IMOC+2bgtgjsOAgNQBM8Kdl1M+aDjVWD6j7sPzs2W39a7ULMZQ3FMaIalhVilW241eZx
 qWbUzmX8rQI1LwV1K7yLwx1NqsnkW3AMVafwaW1Ko3MbKVg0g3zfXn6xXVoSIVnwJEldzrXz+a8
 dwKg/Bzve5FqjZuJK9kLj85iF+s8UoLmWB2SxOX83ICxo6z8ybkzlTlPQCJ9bMzj5KyIpbpFGEC
 /0I4lS7+Nx2dRdWywhrslhkpAx/i0zw==
X-Received: by 2002:a05:600c:698d:b0:4bd:46dd:e66e with SMTP id
 5b1f17b1804b1-4bd9df45183mr18545405e9.1.1797497781134; 
 Thu, 17 Dec 2026 00:56:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3?
 ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9286e05esm77610945e9.1.2026.12.17.00.56.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:56:20 -0800 (PST)
Message-ID: <26a2feb3-d49b-42e7-ab95-5bb2c26e1cc8@linaro.org>
Date: Thu, 17 Dec 2026 09:56:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 3/3] nvme: Drop late completions of commands that timed out
To: Bin Meng <bmeng.cn@gmail.com>, Alexey Charkov <alchark@flipper.net>
Cc: u-boot@lists.u-boot-project.org, Zhikang Zhang <zhikang.zhang@nxp.com>,
 Wenbin Song <wenbin.song@nxp.com>, Tom Rini <trini@konsulko.com>,
 Prashant Kamble <prashant.kamble223@gmail.com>, Torsten Duwe <duwe@suse.de>
References: <20261113-nvme-fixes-v1-0-a181c72f40e7@flipper.net>
 <20261113-nvme-fixes-v1-3-a181c72f40e7@flipper.net>
 <CAEUhbmWGwG1y6rXVopFGLmioyRyxW6_u0nWjphaKiy5G=BwjEA@mail.gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <CAEUhbmWGwG1y6rXVopFGLmioyRyxW6_u0nWjphaKiy5G=BwjEA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ha,

On 11/20/26 01:52, Bin Meng wrote:
> On Fri, Nov 13, 2026 at 8:00 PM Alexey Charkov <alchark@flipper.net> wrote:
>>
>> When a command times out, nvme_submit_sync_cmd() returns without
>> consuming its completion queue entry, so the entry posted when the
>> command does finish is taken as the completion of the next command.
>> That command then returns before its own data has arrived, and every
>> later one stays a completion behind for as long as the queue lives.
>>
>> On a Rock 5B whose disk is slow to serve its first read, this turns a
>> failed GPT probe of LBA 0 into a successful DOS probe, which consumes
>> the late completion of the GPT read and leaves the disk recorded as
>> having a single whole-disk partition of type 0xee.
>>
>> Check the command ID of each completion, and consume the entries of
>> other commands instead of returning them, so a timed-out command no
>> longer desynchronises the queue.
>>
>> Fixes: 982388eaa991 ("nvme: Add NVM Express driver support")
>> Signed-off-by: Alexey Charkov <alchark@flipper.net>
>> ---
>>   drivers/nvme/nvme.c | 18 ++++++++++++++++--
>>   1 file changed, 16 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
>> index a7950227abb8..37f5a3ce4b10 100644
>> --- a/drivers/nvme/nvme.c
>> +++ b/drivers/nvme/nvme.c
>> @@ -209,8 +209,22 @@ static int nvme_submit_sync_cmd(struct nvme_queue *nvmeq,
>>
>>          for (;;) {
>>                  status = nvme_read_completion_status(nvmeq, nvmeq->cq_head);
>> -               if ((status & 0x01) == nvmeq->cq_phase)
>> -                       break;
>> +               if ((status & 0x01) == nvmeq->cq_phase) {
>> +                       u16 cid = readw(&nvmeq->cqes[nvmeq->cq_head].command_id);
> 
> I think this should be using le16_to_cpu()
> 
>> +
>> +                       if (cid == le16_to_cpu(cmd->common.command_id))
> 
> Just cid == cmd->common.command_id, because cmd->common.command_id is
> already host endian by nvme_get_cmd_id()

Please fix patch 3 with Bin's comments,

Thanks,
Neil

> 
>> +                               break;
>> +
>> +                       /*
>> +                        * A command which timed out earlier has completed
>> +                        * after all. Consume its entry, so that it is not
>> +                        * taken for the completion of this command.
>> +                        */
>> +                       pr_warn("nvme: dropping late completion of cmd %#x\n",
>> +                               cid);
>> +                       nvme_consume_cqe(nvmeq);
>> +                       continue;
>> +               }
>>                  if (timeout_us > 0 && (timer_get_us() - start_time)
>>                      >= timeout_us) {
>>                          pr_warn("nvme: cmd %#x timed out\n", cmd->common.command_id);
>>
>> --
> 
> Regards,
> Bin

